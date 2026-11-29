{
  pkgs,
  lib,
  ...
}: {
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-zen4;
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelPatches = [
    # NOTE: This configuration was partly made using claude AI.
    # It would take too much time to configure every single option one by one manually.
    {
      name = "asus-tuf-a16-optimized";
      patch = null;
      structuredExtraConfig = with lib.kernel; {
        # ── Version & Identification ──────────────────────────────────────────
        LOCALVERSION_AUTO = yes;

        # ── Wine/Proton Gaming Features ───────────────────────────────────────
        NTSYNC = module;

        # ── Scheduler & Performance ───────────────────────────────────────────
        SCHED_CLASS_EXT = yes;
        PREEMPT_DYNAMIC = yes;

        HZ_1000 = yes;
        NO_HZ_IDLE = yes;
        NO_HZ_FULL = no;

        # ─── AMD Power & Frequency ─────────────────────────────────────────────
        X86_AMD_PSTATE = yes;
        X86_AMD_PSTATE_DEFAULT_MODE = freeform "3";
        AMD_PMC = module;
        X86_AMD_FREQ_SENSITIVITY = module;
        CPU_FREQ_GOV_SCHEDUTIL = yes;

        # ─── Compression ──────────────────────────────────────────────────────
        ZRAM = lib.mkForce module;

        CRYPTO_ZSTD = yes;
        CRYPTO_LZ4HC = no;
        ZSWAP = yes;
        ZSWAP_DEFAULT_ON = yes;
        ZSWAP_COMPRESSOR_DEFAULT_ZSTD = yes;

        # ─── GPU: AMD ─────────────────────────────────────────────────────────
        DRM = yes;
        DRM_AMDGPU = module;
        DRM_AMDGPU_USERPTR = yes;
        DRM_AMD_DC = yes;
        DRM_AMD_DC_FP = yes;
        HSA_AMD = yes;

        # ─── Storage ──────────────────────────────────────────────────────────
        BLK_DEV_NVME = yes;
        NVME_AUTH = lib.mkForce yes;
        NVME_MULTIPATH = lib.mkForce no;
        BTRFS_FS = yes;
        BTRFS_FS_POSIX_ACL = yes;
        EXT4_FS = yes;
        EXT4_FS_POSIX_ACL = yes;
        BLK_DEV_SD = module;
        FAT_FS = lib.mkForce yes;
        VFAT_FS = lib.mkForce yes;
        NLS_CODEPAGE_437 = lib.mkForce yes;
        NLS_ISO8859_1 = lib.mkForce yes;

        # ─── Network: Realtek RTL8852CE ───────────────────────────────────────
        R8169 = module;
        WLAN_VENDOR_REALTEK = yes;
        RTW89 = module;
        RTW89_CORE = module;
        RTW89_PCI = module;
        MAC80211 = module;
        CFG80211 = module;
        RFKILL = yes;
        TUN = module;

        # ─── Bluetooth (Realtek combo) ────────────────────────────────────────
        BT = module;
        BT_BREDR = yes;
        BT_LE = yes;
        BT_HCIBTUSB = module;
        BT_RTL = module;
        BT_BNEP = module;
        BT_RFCOMM = module;

        # ─── Sound (built in so audio probes during kernel init, before userspace) ─
        SOUND = yes;
        SND = yes;
        SND_PCM = yes;
        SND_HDA_INTEL = yes;
        SND_HDA_GENERIC = yes;
        SND_HDA_CODEC_ALC269 = yes;
        SND_HDA_CODEC_REALTEK_LIB = yes;
        SND_HDA_CODEC_REALTEK = option yes;
        SND_HDA_CODEC_HDMI = module;
        SND_USB_AUDIO = module;

        # ─── USB ──────────────────────────────────────────────────────────────
        USB_XHCI_HCD = module;
        USB_XHCI_PCI = module;
        USB_ACM = module;

        # ─── Added from modprobed-db scan (loaded but missing from config) ────
        KVM_AMD = module;
        AMD_PMF = module;
        SP5100_TCO = module;
        SENSORS_SPD5118 = module;
        HID_MULTITOUCH = module;
        I2C_HID_ACPI = module;

        # ─── HID / Input ──────────────────────────────────────────────────────
        USB_HID = module;
        HID_GENERIC = module;
        HID_LOGITECH = module;
        HID_LOGITECH_DJ = module;
        HID_LOGITECH_HIDPP = module;

        # ─── ASUS Laptop & Sensors ────────────────────────────────────────────
        SENSORS_K10TEMP = module;

        ASUS_WMI = module;
        ASUS_NB_WMI = module;

        ACPI_WMI = yes;
        ACPI_VIDEO = yes;
        ACPI_BATTERY = yes;
        BACKLIGHT_CLASS_DEVICE = yes;
        ASUS_LAPTOP = no; # no
        I2C_PIIX4 = module;
        I2C_CHARDEV = module;

        # ═══════════════════════════════════════════════════════════════════════
        # DISABLE EVERYTHING NOT NEEDED
        # ═══════════════════════════════════════════════════════════════════════

        # CPU vendors (AMD only)
        # CPU_SUP_* are only user-selectable when PROCESSOR_SELECT is on (which needs EXPERT)
        EXPERT = lib.mkForce yes;
        PROCESSOR_SELECT = lib.mkForce yes;
        CPU_SUP_INTEL = lib.mkForce no;
        CPU_SUP_HYGON = lib.mkForce no;
        CPU_SUP_CENTAUR = lib.mkForce no;
        CPU_SUP_ZHAOXIN = lib.mkForce no;

        # Graphics (No Intel/NVIDIA open-source)
        DRM_AMDGPU_SI = lib.mkForce no;
        DRM_AMDGPU_CIK = lib.mkForce no;
        DRM_I915 = lib.mkForce no;
        DRM_NOUVEAU = lib.mkForce no;
        DRM_RADEON = lib.mkForce no;
        DRM_VIRTIO_GPU = lib.mkForce no;

        # Virtualization (keep KVM AMD only)
        HYPERVISOR_GUEST = lib.mkForce no;

        # Enterprise & Server Networking
        NET_VENDOR_INTEL = lib.mkForce no;
        NET_VENDOR_MELLANOX = lib.mkForce no;
        NET_VENDOR_QLOGIC = lib.mkForce no;
        NET_VENDOR_CISCO = lib.mkForce no;
        NET_VENDOR_EMULEX = lib.mkForce no;
        NET_VENDOR_SUN = lib.mkForce no;
        NET_VENDOR_AMAZON = lib.mkForce no;
        NET_VENDOR_GOOGLE = lib.mkForce no;
        NET_VENDOR_MICROSOFT = lib.mkForce no;

        # WiFi vendors (keep Realtek only)
        WLAN_VENDOR_INTEL = lib.mkForce no;
        WLAN_VENDOR_BROADCOM = lib.mkForce no;
        WLAN_VENDOR_ATH = lib.mkForce no;
        WLAN_VENDOR_MARVELL = lib.mkForce no;
        WLAN_VENDOR_MEDIATEK = lib.mkForce no;
        WLAN_VENDOR_TI = lib.mkForce no;
        WLAN_VENDOR_RSI = lib.mkForce no;
        WLAN_VENDOR_ZYDAS = lib.mkForce no;

        # ─── Webcam & Virtual Camera Support ───────────────────────────────────
        SND_SOC = module;
        MEDIA_SUPPORT = module;
        MEDIA_CAMERA_SUPPORT = yes;
        VIDEO_DEV = module;
        MEDIA_CONTROLLER = yes;
        VIDEOBUF2_CORE = module;
        VIDEOBUF2_V4L2 = module;
        VIDEOBUF2_MEMOPS = module;
        VIDEOBUF2_VMALLOC = module;
        USB_VIDEO_CLASS = module;

        # Enterprise Storage
        INFINIBAND = lib.mkForce no;
        FCOE = lib.mkForce no;
        SCSI_AACRAID = lib.mkForce no;
        SCSI_UFSHCD = lib.mkForce no;
        FUSION = lib.mkForce no;

        # Legacy buses & peripherals
        FIREWIRE = lib.mkForce no;
        PCCARD = lib.mkForce no;
        CAN = lib.mkForce no;
        NFC = lib.mkForce no;
        ATM = lib.mkForce no;
        MTD = lib.mkForce no;
        IIO = lib.mkForce no;
        STAGING = lib.mkForce no;
        COMEDI = lib.mkForce no;
        RAPIDIO = lib.mkForce no;

        # Legacy USB (keep XHCI only)
        USB_OHCI_HCD = lib.mkForce no;
        USB_UHCI_HCD = lib.mkForce no;
        USB_EHCI_HCD = lib.mkForce no;

        # Other laptop brands (keep ASUS only)
        X86_PLATFORM_DRIVERS_DELL = lib.mkForce no;
        X86_PLATFORM_DRIVERS_HP = lib.mkForce no;
        ACER_WMI = lib.mkForce no;
        SAMSUNG_LAPTOP = lib.mkForce no;
        GIGABYTE_WMI = lib.mkForce no;
        CHROME_PLATFORMS = lib.mkForce no;

        # Legacy filesystems
        XFS_FS = lib.mkForce no;
        JFS_FS = lib.mkForce no;
        GFS2_FS = lib.mkForce no;
        OCFS2_FS = lib.mkForce no;
        NILFS2_FS = lib.mkForce no;
        F2FS_FS = lib.mkForce no;
        CIFS = lib.mkForce no;
        NFS_FS = lib.mkForce no;
        ADFS_FS = lib.mkForce no;
        HFS_FS = lib.mkForce no;
        HFSPLUS_FS = lib.mkForce no;
        UDF_FS = lib.mkForce no;
        SATA_AHCI = lib.mkForce (option no);
        DRM_XE = lib.mkForce (option no);

        # Guest/virtual GPUs (you only use KVM_AMD as a host)
        DRM_QXL = lib.mkForce (option no);
        DRM_BOCHS = lib.mkForce (option no);
        DRM_CIRRUS_QEMU = lib.mkForce (option no);
        DRM_VMWGFX = lib.mkForce (option no);
        DRM_VBOXVIDEO = lib.mkForce (option no);

        # Legacy filesystems (same idea as your existing list)
        BFS_FS = lib.mkForce (option no);
        EFS_FS = lib.mkForce (option no);
        HPFS_FS = lib.mkForce (option no);
        MINIX_FS = lib.mkForce (option no);
        OMFS_FS = lib.mkForce (option no);
        QNX4FS_FS = lib.mkForce (option no);
        QNX6FS_FS = lib.mkForce (option no);
        SYSV_FS = lib.mkForce (option no);
        UFS_FS = lib.mkForce (option no);
        CEPH_FS = lib.mkForce (option no);
        CEPH_FS_POSIX_ACL = lib.mkForce (option no);
        SATA_MOBILE_LPM_POLICY = lib.mkForce (option no);
        ORANGEFS_FS = lib.mkForce (option no);

        # Sensor drivers (keep AMD only) # CHANGED: comment no longer mentions NCT6775
        SENSORS_APPLESMC = lib.mkForce no;
        SENSORS_CORETEMP = lib.mkForce no;
        SENSORS_IT87 = lib.mkForce no;
        INTEL_RAPL = lib.mkForce no;

        # Intel hardware
        INTEL_MEI = lib.mkForce no;
        INTEL_TH = lib.mkForce no;

        # Debug & Tracing
        DEBUG_INFO_BTF = yes;
        DEBUG_FS = yes;
        DYNAMIC_DEBUG = lib.mkForce no;
        SCHEDSTATS = lib.mkForce no;
        DETECT_HUNG_TASK = lib.mkForce no;
        FTRACE = yes;
        KPROBES = yes;
        MAGIC_SYSRQ = yes;
        SLUB_DEBUG = lib.mkForce no;
        KFENCE = lib.mkForce no;

        # Some extra stuff
        USB4 = module;
        # FIXED: THUNDERBOLT removed (USB4 covers it in current kernels)
        TYPEC_UCSI = module;
        UCSI_ACPI = module;
        # FIXED: AMD_XDNA is not the current symbol name; the NPU driver is DRM_ACCEL_AMDXDNA
        DRM_ACCEL = yes;
        DRM_ACCEL_AMDXDNA = module;
        SND_SOC_AMD_PS = module;
        RTW89_8852CE = module;
        ASUS_ARMOURY = module;
        CRYPTO_DEV_CCP = yes;
        CRYPTO_DEV_SP_PSP = yes;
      };
    }
    {
      name = "unused-option-fixes";
      patch = null;
      structuredExtraConfig = with lib.kernel; {
        HYPERV = lib.mkForce (option no);
        INTEL_IDLE = lib.mkForce (option no);
        INTEL_TDX_GUEST = lib.mkForce (option no);
        CEPH_FSCACHE = lib.mkForce (option no);
        CHROMEOS_LAPTOP = lib.mkForce (option no);
        CHROMEOS_PSTORE = lib.mkForce (option no);
        CHROMEOS_TBMC = lib.mkForce (option no);
        CIFS_DFS_UPCALL = lib.mkForce (option no);
        CIFS_FSCACHE = lib.mkForce (option no);
        CIFS_UPCALL = lib.mkForce (option no);
        CIFS_XATTR = lib.mkForce (option no);
        CROS_EC = lib.mkForce (option no);
        CROS_EC_I2C = lib.mkForce (option no);
        CROS_EC_ISHTP = lib.mkForce (option no);
        CROS_EC_LPC = lib.mkForce (option no);
        CROS_EC_SPI = lib.mkForce (option no);
        CROS_KBD_LED_BACKLIGHT = lib.mkForce (option no);
        DEVFREQ_THERMAL = lib.mkForce (option no);
        DRM_AMD_DC_SI = lib.mkForce (option no);
        DRM_HYPERV = lib.mkForce (option no);
        DRM_I915_GVT = lib.mkForce (option no);
        DRM_I915_GVT_KVMGT = lib.mkForce (option no);
        DRM_NOUVEAU_SVM = lib.mkForce (option no);
        F2FS_FS_COMPRESSION = lib.mkForce (option no);
        FSCACHE_STATS = lib.mkForce (option no);
        INFINIBAND_IPOIB = lib.mkForce (option no);
        INFINIBAND_IPOIB_CM = lib.mkForce (option no);
        INTEL_HFI_THERMAL = lib.mkForce (option no);
        KVM_GUEST = lib.mkForce (option no);
        MOUSE_PS2_VMMOUSE = lib.mkForce (option no);
        MTD_COMPLEX_MAPPINGS = lib.mkForce (option no);
        NFS_FSCACHE = lib.mkForce (option no);
        NFS_LOCALIO = lib.mkForce (option no);
        NFS_SWAP = lib.mkForce (option no);
        NFS_V3_ACL = lib.mkForce (option no);
        NFS_V4_2 = lib.mkForce (option no);
        NFS_V4_SECURITY_LABEL = lib.mkForce (option no);
        PARAVIRT_TIME_ACCOUNTING = lib.mkForce (option no);
        SCSI_LOWLEVEL_PCMCIA = lib.mkForce (option no);
        STAGING_MEDIA = lib.mkForce (option no);
        TDX_GUEST_DRIVER = lib.mkForce (option no);
        USB_EHCI_ROOT_HUB_TT = lib.mkForce (option no);
        USB_EHCI_TT_NEWSCHED = lib.mkForce (option no);
        X86_INTEL_TSX_MODE_AUTO = lib.mkForce (option no);
        X86_SGX = lib.mkForce (option no);
        X86_SGX_KVM = lib.mkForce (option no);
        XEN = lib.mkForce (option no);
      };
    }
  ];
}
