Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160528;
	b=JPFmTsENoLspFBPZ9Vib2hCm6tMhOCHVbzaC+FEXxn1hAswmzxkDgDyqTEVu7vOLGWUO
	 H/20igVyVWE8kut2Q7kXvCkxoRyJl66OSGApo6KxJ6V9XG1uXNMFpdj1d6MVJtAQS+JtI
	 oXXNFOgr3yUzsUCYbsF0Ve6JA3f54LtuDLuErvlntKqIP4A0L8GbkTqs45NhS3WH/shLJ
	 dDylO5BgWykNtVgjWT9qKBWnVQzSkKhkHHLZZdpalwS4N8zGp28OBod3lzDphdBj51NFy
	 7odFB9SV4van4klEpJP309rUuyHz+huqQ3PE6ahpBdD7Uz2IisxHm1QYu/8Og1dUfVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding;
	bh=URgKqiZOERAoGaKzxzQc4VUO4VCiIXOLQrN3LRko2tg=;
	b=lmC2YQ10KymH8LwBOxGFyb7PXNiSFvT98rQ9eRDcLz7QzUw7DqPmC4rbqbf+iG7Htrd4
	 azwRDtSuIpCDveXXu/PHU9kCYIBdOEdljrx9MMPiy4Obg8FYl+lm//6e3DmeQUbkhBWYH
	 o8HEObfcTkOFfpMQY6DPijwyiiyTGoE3yjK7lVpKhMA6LQNGk76iPSO3HitlvHgdy/kYJ
	 4MRc5UkuhCfVdA58tFeKyN5M2dvEk3izyQeMRycQQjiYBWpWY6kA7Ky0RpWGV5PtVh1m8
	 Ijp9kqjkZpWWupGjTa1L9FxLJ0yPpj1Y22lFJghG0zmTu5WZ8XTFyLpLt4pfeHpGM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wSN//1KS";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D97B606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 01:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D97B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSN//1KS
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4080558eec.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 17:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160527; x=1798765327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=URgKqiZOERAoGaKzxzQc4VUO4VCiIXOLQrN3LRko2tg=;
        b=wSN//1KSB1IQ2KiHYs1G/VpKuIojzRDfHXfZQJPaWFiBKW5K89Yu6QwULl4raNqr0x
         k8TdsT9sU/D+9TQb5YSBIhWkOB9aEn8zvdscEFCHaGdJDOw8vw5+a0AdLXAfIzvgVfDi
         tM2iOvIFaBctZxg5e5SbyGFqyV3LsBXm0YVsZzi6SKF/ee1WtXRlRrhYPwUarqmzwbUR
         UZxWP3IhkfWzjpMzxtQ+Fsr0gPYrFtfqvu75gdyLAnO5+r0HMmK1DMpviyQlVZa6ToW4
         wxTVQlIZyxJqfsQFS+SRnsHCZ6jdGFe8hQIsbjJNjXVf2aswPkhNpupmmTldzVjFaEv6
         wr9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160527; x=1798765327;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=URgKqiZOERAoGaKzxzQc4VUO4VCiIXOLQrN3LRko2tg=;
        b=Z/Cq9dabV9Dis5ggz1h7POs6bZgqbxfhMcn26olT5Xd6FVBHAEgKTjLZ0oftw/F3iF
         CVTFGhRmTrTPovZhVytXNYkb6mfA+tLurfthjFFjzdFkb0c8msmwhsCLN//si3WM29is
         gWICebOadaq+6Ny9DY5sn6SH2cooJ92CRNsWe/WRX/sUwI4qTnjq/u36NgB6h2SPpmqC
         +qoINtpUczss2cdGDJ2XxYpRYmvir1FX/8iU+gd6gwB3vLOI/4IZD4wCMpKwU+QFicx4
         PNdS2hYU5vshSqVeS9jy1f+JteXvrb6UytIRkUnbrdQSz3sR38MwkadL0Qf4Od7qZHox
         nfXA==
X-Forwarded-Encrypted: i=1; AL+hErGUykC7HqdCpF+AW90DS6/80SlNt+t2Vp+kScoY+ztdw3x3OA2Xk+km/7Z6xJ5tvK5a9BF7RgUOqfcBAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6K4OoFtUikrMzJg2Pa7YI+zQyXp2VKCHTTMHxWsHovX+x8sNJ
	KxR5+vmuAg4s2XS9itTVY6L+qQ8Gh2NffEaaUtu2ENFZSEMNfrYuApVLvP+J+Q==
X-Gm-Gg: AZFdTZepSKCtXirbEogcSEA+OPNA+hpxM/8uEpuHdZ6FsG7Pb/zUAy790HohwjpeKFf
	mchqTOpq9rp385mi/6TBQj/63VV8tS/TFqllg9+iVwUgBN5JS61Fe1UrEeIrdXUzVAodPfAa80A
	7PSEkom9CL7ST/U9pUI/GzawBX8Ii37dbtwhrpvVR1BYKjOLWMSplwTpC8z2EVHNvp+a2Re0SuC
	SdcZOaVk3cZqyJ0JOBUK6ZHeOm0NuNT/5W41egCN4xmkmqwhPDmpWTwVfxjsVXoD04xcgMFfL4l
	w/1+grWI2FSeH9kmdw7npK9+Yo9ydXpfQ0NgHeN1KXioQIY4B/WiIKdB4LSCKaKk6shc0/B4v9R
	/i3vq87/XMvxDDCI9rt2ZmNjc1eEml3JD23Mj0fPiCvv4GyiaQrvFBFEIsRu97bFCk2fi1GmBi8
	8SDzeftoiUT3wqi3RjGhUZuvRwejPwGkLKWtZpkG9OIm5l+GTNrbUvxsNgNzd0sV5i7Z0d2tecM
	hSb+qfn4MYYCorO7AtPaq48zy+xipwnfW4OlsgoJtXvWAWHJ8BmWmfmBLPJdQtl8AVUTUiM0DU0
	5ocmmsJnd6QJHzUiEaz8ATJ58hYodO/7VNbp+1ZBwKSeI5DbcCZWsZGjB8YO2utZcyy6DFOQ+XV
	lgnGwmAqtRz2pKlg=
X-Received: by 2002:a05:693c:25c6:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38b180cdfa6mr14309212eec.2.1798160526194;
        Thu, 24 Dec 2026 17:02:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm6167156eec.11.2026.12.24.17.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:02:05 -0800 (PST)
Date: Thu, 24 Dec 2026 17:02:03 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org
Subject: [git pull] Input updates for v7.5-rc0
Message-ID: <ay3AeooLvJt_KDm4@google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus,

Please pull from:

	git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.5-rc0

to receive updates for the input subsystem. You will get:

- Updates to the touchscreen helper to parse touchscreen-x-mm and
  touchscreen-y-mm properties for axis resolution along with KUnit
  tests, and updates to wacom_w9000, goodix-berlin, and apple_z2 so
  they use or preserve the computed resolution

- Input handler and force-feedback fixes: preventing s16 negation
  overflow and 180-degree force inversion in fixp-arith and
  ff-memless, avoiding signed overflow and undefined shifts in joydev,
  and propagating EVIOCSFF copy errors in evdev

- Support for STMicroelectronics FTS5 touchscreens in stmfts and its
  device tree binding, along with fixes for reset readiness, system
  resume when open, FIFO event parsing, slot validation, and axis
  transforms

- Support for the Cypress touchkey controller on Samsung Galaxy S6
  (cypress,zeroflte-touchkey) in tm2-touchkey and its device tree
  binding

- Fixes and cleanups for hid-rmi, acked by Jiri Kosina, hardening
  report and transfer bounds, failing short output writes, limiting
  0xff stripping to attention reports, fixing suspend, reset work, and
  page-0 tracking, avoiding GFP_ATOMIC allocation with hard IRQs
  disabled, and adopting scoped cleanups

- Updates to Synaptics RMI4 F12 to fix Data1 size bounds and read only
  object data on attention interrupts to improve SMBus report rates,
  plus enabling SMBus/RMI4 mode on ThinkPad P14s Gen 2i (LEN2072) in
  the synaptics driver

- Removal of obsolete drivers: legacy platform-data-only lm8323 and
  lm8333 keypads, and yealink and cm109 USB VoIP handsets, which also
  lets non-phone CM109 audio and radio devices bind to usbhid without
  blacklisting

- Removal of legacy platform data support from ads7846, tsc2007,
  max7359_keypad, and regulator-haptic, along with filtering and IRQ
  cleanups in ads7846 and tsc2007, and conversion of soc_button_array
  to software nodes and IRQ resources

- Hardening and cleanups for the Logitech ADI joystick driver fixing
  out-of-bounds writes in packet reading and two-stream merging and
  validating ID packet axis and button counts against model tables

- Fixes for wacom_w8001 resolving disconnect teardown order and probe
  lifetime races and assigning distinct phys paths to pen and touch
  devices

- A fix for serport deferring write_wakeup() notifications to a worker
  to break a UART port lock deadlock when serio drivers such as
  I-Force transmit from their wakeup callback

- Driver bug fixes: full 44-byte touch reads in silead, Elo 2700 touch
  release in usbtouchscreen, dedicated IRQ debouncing and dropping
  BUG() on wake IRQs in gpio-keys, preserving the shared UART RX pin
  in rb532_button, wakeup event reporting in pm8941-pwrkey, and PM and
  teardown fixes in s6sy761, xpad, cyttsp5, bma150, and psxpad-spi

- Bounds-checking and memory-safety fixes across matrix_keypad,
  mt6779-keypad, lpc32xx-keys, tegra-kbc, applespi, goodix_berlin_spi,
  max7360-rotary, db9, spaceball, adafruit-seesaw, and amijoy, plus
  converting cyapa, elan_i2c, and synaptics-rmi4 to 4-argument
  i2c_smbus_read_block_data()

- Device tree binding updates adding MediaTek MT8173, MT6595, and
  MT6895 keypad compatibles, Goodix GT970 support, and touchscreen.yaml
  and power supply properties for Hynitron CST816x

- Assorted cleanups, Kconfig fixes, and managed resource conversions
  across the Dreamcast Maple drivers (maple_keyb, maplemouse,
  maplecontrol), da9055_onkey, adp5585, ep93xx_keypad, omap4_keypad,
  nxp-bbnsm-pwrkey, ti_am335x_tsc, n64joy, drv260x, cobra, amikbd, and
  Asus Transformer EC drivers.

There will be a conflict in arch/arm/mach-pxa/spitz.c because dropping
ads7846 platform data removes an include from it while the legacy PXA
board files were deleted. Please resolve it by deleting the file.

Changelog:
---------

Aibing Chen (2):
      Input: adi - use scnprintf() for the device name
      Input: cobra - use scnprintf() for the device physical path

Alexander Letuchiy (1):
      dt-bindings: input: mediatek,mt6779-keypad: Add compatible for MT6895

Andreas Kemnade (3):
      Input: gpio-keys - do not rely on debouncing capabilities of dedicated irqs
      Input: gpio-keys - do not BUG() on requested wakeirqs
      Input: cyttsp5 - use dev_err_probe() to hide EPROBE_DEFER

Arina Kharlamova (1):
      Input: bma150 - fix runtime PM usage count leak in open

Cong Nguyen (1):
      Input: psxpad-spi - use devm_pm_runtime_enable()

David Heidelberg (5):
      Input: stmfts - wait for controller ready after reset
      dt-bindings: input: touchscreen: st,stmfts: Improve example
      dt-bindings: input: touchscreen: st,stmfts: Introduce STM FTS5
      Input: stmfts - support FTS5
      Input: stmfts - restore touch after system resume with the device open

Dmitry Mikushin (3):
      Input: synaptics-rmi4 - f12: pass Data1-relative size to process_objects
      Input: synaptics-rmi4 - f12: read only the object data on attention
      Input: synaptics - add LEN2072 to smbus_pnp_ids for ThinkPad P14s Gen 2i

Dmitry Torokhov (71):
      Input: s6sy761 - fix error handling in power management paths
      Input: drv260x - switch to using fsleep()
      Input: wacom_w8001 - fix teardown order and device lifetime
      Input: wacom_w8001 - assign distinct phys paths to pen and touch devices
      Input: wacom_w8001 - use ACQUIRE() for interruptible mutex in w8001_open()
      Input: da9055_onkey - switch to using managed resources
      Input: lm8323 - remove driver
      Input: lm8333 - remove driver
      Input: touchscreen - parse touchscreen-x-mm and touchscreen-y-mm
      Input: wacom_w9000 - rely on touchscreen_parse_properties() for resolution
      Input: goodix-berlin - set default resolution before parsing properties
      Input: apple_z2 - set default resolution before parsing properties
      Input: stmfts - do not abort event parsing on non-touch events
      Input: stmfts - validate slot ID in touch events
      Input: stmfts - use touchscreen_report_pos() for coordinates
      Input: cyapa - use 4-argument i2c_smbus_read_block_data()
      Input: elan_i2c - use 4-argument i2c_smbus_read_block_data()
      Input: synaptics-rmi4 - use 4-argument i2c_smbus_read_block_data()
      Input: ads7846 - consolidate coordinate filtering logic
      Input: tsc2007 - drop platform data support
      Input: tsc2007 - remove unneeded memory barriers
      Input: tsc2007 - fix minor coding style issues
      Input: tsc2007 - do not register input device without IRQ
      Input: tsc2007 - use IRQF_NO_AUTOEN when requesting interrupt
      Input: tsc2007 - drop unnecessary cast in tsc2007_calculate_resistance()
      Input: tsc2007 - use scnprintf() when formatting phys string
      Input: tsc2007 - drop redundant error message on IRQ request failure
      HID: rmi: return error on short output report writes
      HID: rmi: only strip trailing 0xff bytes from attention reports
      HID: rmi: validate read data report and protocol transfer bounds
      HID: rmi: fix device lifecycle, suspend, and reset work handling
      HID: rmi: re-select page 0 across device resets
      HID: rmi: avoid GFP_ATOMIC allocation with hard IRQs disabled
      HID: rmi: do not mutate shared platform data template
      HID: rmi: use put_unaligned_le16() to populate output reports
      HID: rmi: use scope-based cleanup for mode feature buffer
      HID: rmi: switch to scoped mutex guards
      HID: rmi: remove dead code and reorder report write helper
      HID: rmi: clean up coding style and logging
      powerpc/configs: drop CONFIG_INPUT_YEALINK from ppc6xx_defconfig
      Input: yealink - remove driver
      powerpc/configs: drop CONFIG_INPUT_CM109 from ppc6xx_defconfig
      Input: cm109 - remove driver
      Input: ads7846 - drop platform data support
      Input: ads7846 - simplify sample filtering
      Input: ads7846 - remove unneeded memory barriers
      Input: ads7846 - remove unused code
      Input: ads7846 - fix minor coding style issues
      Input: max7359_keypad - drop platform data support
      Input: max7359_keypad - fix coding style issues
      Input: regulator-haptic - drop platform data support
      Input: regulator-haptic - fix coding style issues
      Input: soc_button_array - use resources to set up IRQ info for gpio-keys
      Input: soc_button_array - use __free() cleanup facilities to free memory
      Input: soc_button_array - convert to software nodes
      Input: maplecontrol - simplify maple_device retrieval in open/close
      Input: maple_keyb - convert to devm
      Input: maplemouse - convert to devm
      Input: maplecontrol - convert to devm
      Input: maple_keyb - fix style issues
      Input: maplemouse - fix style issues
      Input: maplecontrol - fix style issues
      Input: maple_keyb - remove redundant 'new' buffer from struct dc_kbd
      Input: adi - fix out-of-bounds write in adi_read_packet()
      Input: adi - bound two-stream packet merge in adi_move_bits()
      Input: adi - validate ID packet axis and button counts
      Input: adi - use explicit fixed-width types and const tables
      Input: adi - simplify device name formatting
      Input: adi - use dev_warn() in adi_id_decode()
      Input: adi - use BIT() and GENMASK() for bitmasks and bit checks
      Input: adi - clean up formatting

Eliav Farber (1):
      Input: adp5585: use devm_blocking_notifier_chain_register()

Gabor Juhos (1):
      Input: rb532_button - don't configure GPIO direction during probe

Geert Uytterhoeven (2):
      Input: Enable compile-testing for KEYBOARD_ASUS_TRANSFORMER_EC
      Input: Enable compile-testing for SERIO_ASUS_TRANSFORMER_EC

Gerard Marull-Paretas (2):
      dt-bindings: input: touchscreen: hynitron,cst816x: Reference touchscreen.yaml
      dt-bindings: input: touchscreen: hynitron,cst816x: Add supply

Guanglei Zhu (6):
      Input: joydev - avoid signed overflow in the broken-axis correction
      Input: db9 - enlarge the Saturn multitap packet buffer
      Input: mt6779-keypad - check the reported row and column
      Input: lpc32xx-keys - reject matrices bigger than the hardware has
      Input: tegra-kbc - check the pin numbers from the device tree
      Input: joydev - avoid an undefined shift in the legacy 0x read

Hossein Naghdbishi (1):
      Input: cyttsp5 - use devm_regulator_bulk_get_enable()

Ian Rogers (1):
      Input: ff-memless - fix 180-degree force inversion from s16 negation overflow

Iván Ezequiel Rodriguez (1):
      Input: evdev - propagate EVIOCSFF copy errors correctly

James Hilliard (1):
      Input: serport - defer write wakeups to a worker

Jiang Tianyou (2):
      dt-bindings: input: cypress,tm2-touchkey: add cypress,zeroflte-touchkey
      Input: tm2-touchkey - add support for cypress,zeroflte-touchkey

Lee Jones (3):
      Input: matrix_keypad - validate GPIO counts against matrix limits
      Input: xpad - flush presence work on xpad360w_start_input() failure
      Input: goodix_berlin_spi - validate SPI max transfer size

Li Ruijian (1):
      fixp-arith: Keep the 16-bit negative peak in range

Maoyi Xie (1):
      Input: silead - read the whole touch report

Michael Auer (1):
      Input: pm8941-pwrkey - report wakeup events

Muzaffer Kadir (1):
      dt-bindings: input: touchscreen: goodix: Add binding for GT970

Peng Fan (4):
      Input: ep93xx_keypad - use devm_pm_set_wake_irq()
      Input: omap4_keypad - use devm_pm_set_wake_irq()
      Input: nxp-bbnsm-pwrkey - use resource managed API to simplify code
      Input: ti_am335x_tsc - use resource managed API to simplify code

Pengpeng Hou (1):
      Input: n64joy - explicitly depend on INPUT=y

Pepe García (1):
      Input: usbtouchscreen - release Elo touch on untouch status

Roman Vivchar (1):
      dt-bindings: input: mediatek,mt6779-keypad: add mt6595

Ryan Brue (1):
      dt-bindings: input: mediatek,mt6779-keypad: add the MT8173 keypad

Shirong Zhao (1):
      Input: max7360-rotary - reject a zero step count

Siqi Chen (1):
      Input: adafruit-seesaw - check i2c_transfer() return value

Thorsten Blum (4):
      Input: amijoy - remove amijoy_phys
      Input: amijoy - fix memory region leak on registration failure
      Input: amikbd - mark amikbd_keycode as __initconst
      Input: amikbd - use ARRAY_SIZE() in amikbd_init_console_keymaps()

Tristan Madani (1):
      Input: applespi - validate ACPI property buffer length

Weidong Wang (1):
      Input: spaceball - zero the driver state on allocation

Diffstat:
--------

 Documentation/.renames.txt                         |   1 -
 .../bindings/input/cypress,tm2-touchkey.yaml       |   1 +
 .../bindings/input/mediatek,mt6779-keypad.yaml     |   3 +
 .../bindings/input/touchscreen/goodix.yaml         |  35 +-
 .../input/touchscreen/hynitron,cst816x.yaml        |  11 +-
 .../bindings/input/touchscreen/st,stmfts.yaml      |  30 +-
 Documentation/input/devices/yealink.rst            | 226 -----
 MAINTAINERS                                        |   6 -
 arch/powerpc/configs/ppc6xx_defconfig              |   2 -
 arch/sh/boards/mach-ecovec24/setup.c               |   1 -
 drivers/hid/hid-ids.h                              |   4 -
 drivers/hid/hid-quirks.c                           |   2 -
 drivers/hid/hid-rmi.c                              | 503 ++++++-----
 drivers/input/evdev.c                              |   5 +-
 drivers/input/ff-memless.c                         |   6 +-
 drivers/input/joydev.c                             |  23 +-
 drivers/input/joystick/Kconfig                     |   2 +-
 drivers/input/joystick/adafruit-seesaw.c           |   2 +
 drivers/input/joystick/adi.c                       | 301 +++++--
 drivers/input/joystick/amijoy.c                    |  21 +-
 drivers/input/joystick/cobra.c                     |   4 +-
 drivers/input/joystick/db9.c                       |   5 +-
 drivers/input/joystick/maplecontrol.c              |  74 +-
 drivers/input/joystick/psxpad-spi.c                |   9 +-
 drivers/input/joystick/spaceball.c                 |   2 +-
 drivers/input/joystick/xpad.c                      |   6 +-
 drivers/input/keyboard/Kconfig                     |  25 +-
 drivers/input/keyboard/Makefile                    |   2 -
 drivers/input/keyboard/adp5585-keys.c              |  18 +-
 drivers/input/keyboard/amikbd.c                    |   8 +-
 drivers/input/keyboard/applespi.c                  |   9 +-
 drivers/input/keyboard/ep93xx_keypad.c             |   8 +-
 drivers/input/keyboard/gpio_keys.c                 |  20 +-
 drivers/input/keyboard/lm8323.c                    | 813 ------------------
 drivers/input/keyboard/lm8333.c                    | 213 -----
 drivers/input/keyboard/lpc32xx-keys.c              |  10 +-
 drivers/input/keyboard/maple_keyb.c                |  66 +-
 drivers/input/keyboard/matrix_keypad.c             |   7 +-
 drivers/input/keyboard/max7359_keypad.c            |  27 +-
 drivers/input/keyboard/mt6779-keypad.c             |   3 +
 drivers/input/keyboard/omap4-keypad.c              |   8 +-
 drivers/input/keyboard/tegra-kbc.c                 |   8 +
 drivers/input/keyboard/tm2-touchkey.c              |  53 ++
 drivers/input/misc/Kconfig                         |  28 -
 drivers/input/misc/Makefile                        |   2 -
 drivers/input/misc/bma150.c                        |   8 +-
 drivers/input/misc/cm109.c                         | 940 --------------------
 drivers/input/misc/da9055_onkey.c                  |  59 +-
 drivers/input/misc/drv260x.c                       |   2 +-
 drivers/input/misc/max7360-rotary.c                |   3 +
 drivers/input/misc/nxp-bbnsm-pwrkey.c              |  15 +-
 drivers/input/misc/pm8941-pwrkey.c                 |   3 +
 drivers/input/misc/rb532_button.c                  |   2 +-
 drivers/input/misc/regulator-haptic.c              |  29 +-
 drivers/input/misc/soc_button_array.c              | 219 +++--
 drivers/input/misc/yealink.c                       | 950 ---------------------
 drivers/input/misc/yealink.h                       | 206 -----
 drivers/input/mouse/cyapa_gen3.c                   |   8 +-
 drivers/input/mouse/elan_i2c_smbus.c               |  36 +-
 drivers/input/mouse/maplemouse.c                   |  43 +-
 drivers/input/mouse/synaptics.c                    |   1 +
 drivers/input/rmi4/rmi_f12.c                       |  20 +-
 drivers/input/rmi4/rmi_smbus.c                     |   4 +-
 drivers/input/serio/Kconfig                        |   3 +-
 drivers/input/serio/serport.c                      |  40 +-
 drivers/input/tests/Makefile                       |   1 +
 drivers/input/tests/touchscreen_test.c             | 209 +++++
 drivers/input/touchscreen.c                        |  18 +-
 drivers/input/touchscreen/ads7846.c                | 506 +++++------
 drivers/input/touchscreen/apple_z2.c               |   2 +-
 drivers/input/touchscreen/cyttsp5.c                |  51 +-
 drivers/input/touchscreen/goodix_berlin_core.c     |   4 +-
 drivers/input/touchscreen/goodix_berlin_spi.c      |   3 +
 drivers/input/touchscreen/s6sy761.c                |  59 +-
 drivers/input/touchscreen/silead.c                 |  20 +-
 drivers/input/touchscreen/stmfts.c                 | 549 ++++++++++--
 drivers/input/touchscreen/ti_am335x_tsc.c          |  93 +-
 drivers/input/touchscreen/tsc2007.h                |   5 +-
 drivers/input/touchscreen/tsc2007_core.c           | 181 ++--
 drivers/input/touchscreen/usbtouchscreen.c         |  15 +-
 drivers/input/touchscreen/wacom_w8001.c            | 372 ++++----
 drivers/input/touchscreen/wacom_w9000.c            |  10 -
 include/linux/fixp-arith.h                         |   8 +-
 include/linux/input/lm8333.h                       |  24 -
 include/linux/platform_data/lm8323.h               |  34 -
 include/linux/platform_data/regulator-haptic.h     |  26 -
 include/linux/platform_data/tsc2007.h              |  23 -
 include/linux/spi/ads7846.h                        |  45 -
 88 files changed, 2321 insertions(+), 5141 deletions(-)
 delete mode 100644 Documentation/input/devices/yealink.rst
 delete mode 100644 drivers/input/keyboard/lm8323.c
 delete mode 100644 drivers/input/keyboard/lm8333.c
 delete mode 100644 drivers/input/misc/cm109.c
 delete mode 100644 drivers/input/misc/yealink.c
 delete mode 100644 drivers/input/misc/yealink.h
 create mode 100644 drivers/input/tests/touchscreen_test.c
 delete mode 100644 include/linux/input/lm8333.h
 delete mode 100644 include/linux/platform_data/lm8323.h
 delete mode 100644 include/linux/platform_data/regulator-haptic.h
 delete mode 100644 include/linux/platform_data/tsc2007.h
 delete mode 100644 include/linux/spi/ads7846.h

Thanks.


-- 
Dmitry
