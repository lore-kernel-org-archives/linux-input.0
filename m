Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305151;
	b=K7dLyFncxZ5Kp4//h+JMTZJSFSiuWTFtX6Y/03g/duQt/yNE0iaexle2Ub18CPnEqIjF
	 IWLnh7Ky0HcfNwNH2WJUp/icfFCTsqL6P0jm5xRljTxqAMoQ1oJiDbQTDkhUesu0ndmkg
	 GKqhu94BdSVMBYQ/jpqgKHU8GwEAaPaQZHo5+XSt/Ijesx+vB2VE+2a6jAV2oJFL6m2cP
	 lla9cP2VA1PM0XdMGnz/5KozVDxSmIUxRNR2p9qJqxaQQdVSG3C6hvDpycCqgqZVhRZ0h
	 4ndGj3RQsvmAhExWHaLHpLr9tyw1iimdOSRcm/a6ejCwqDdb2kYH3NO4ptAy85a7NCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305151;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=xjzvqCjlBWmHbXnL+roMmWJT8xGXZEuOBFLAxLihz7M=;
	b=Efe55BWPMN06YSnN+623XSTqG56s+/7K42pK2tfDzQIPtuwYJ175i2p/XKM2Qe7PVNGF
	 Y7WLINQk/tzOhcUXOLU4xByCqLC+PAynWAOLKgolMA9Ux3uDoLoWVhu9KnuCbQidwGdSn
	 pqlThgBO6scb/QxGxLr2e4CVUlkXZrvIyawrbHRbOYXTg/EQi6y005bbdAaJGpw/DtNWI
	 9es2XoMQQ+x9P+WcitAqN9U2L8wyEiOUUm5l6WOSpkMo7bUFwaAh/icqFLQZqUd97w3O2
	 aBY/w1UHoY0/TM4dkeKPIS8a15f2PvXJ2Sur3ItTG0lgPiEZxxXJVcoP+KTXMVlrQbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqwBsKop;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95403606A322;
	Thu,  3 Dec 2026 13:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95403606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqwBsKop
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305150; x=1827841150;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=xjzvqCjlBWmHbXnL+roMmWJT8xGXZEuOBFLAxLihz7M=;
  b=SqwBsKop2Oor/WvMk2C7YjSBCNcwwJR5lOLGWwL/hlrJgZkz05+OCpaX
   /QJMLj3i2VsmkHULb06ESVjrfSkChdLufpZjJzGLR8h2LMxOhwGd6/eG5
   PI1vN1xWYa0CHSB3RCi5LaZW7t97aE+JYSnMSCKOoaJBnQnkegh9EokaY
   B1PeRtp3qO/B5ToEu4q7ReQrkXxeP5Zhq0mSCN++B80amvudEmSoBGcjT
   VSJlWTnjHKBmC1okrz7wTMKL8cJ1Z/zKmpD4azz/4xBjvzZIDiWr6RJjb
   Xv6xt79LqNvbZZOJgA6RzGScsRUdR/byZmYClLB5tJkyM8nLDJnWr/JMx
   Q==;
X-CSE-ConnectionGUID: WwvpyP2MSNKAratn2xMVTg==
X-CSE-MsgGUID: 6+t8e14+RIWP1airHKgEQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5114362"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5114362"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:39:07 -0800
X-CSE-ConnectionGUID: CkZBjgRsTXG34gUXDXxtjQ==
X-CSE-MsgGUID: jRUFCtepTN+lc0bUe3ZiYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13641059"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.113])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:38:59 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 3 Dec 2026 15:38:54 +0200 (EET)
To: Rong Zhang <i@rong.moe>
cc: ciro.pedrini@gmail.com, Mark Pearson <mpearson-lenovo@squebb.ca>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, 
    Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
    Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
    David Cemin <dcemin@nvidia.com>, Marco Giunta <marco_giunta@outlook.it>, 
    Werner Sembach <wse@tuxedocomputers.com>, 
    Aaron Erhardt <aer@tuxedocomputers.com>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, 
    linux-input@vger.kernel.org
Subject: Re: [PATCH v4] HID: lenovo-legion: Add keyboard backlight driver
 for Legion Gen 10
In-Reply-To: <18e4b16c0d1c80e7e72d3c1b9656e5a6753d205e.camel@rong.moe>
Message-ID: <763d672c-0d4b-81ac-2d51-72e29fde8a14@linux.intel.com>
References: <20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com>  <f5c43b15ab806a0ca9e036b2fb29ef13c62423a8.camel@rong.moe>  <582b3fa9-c290-65d8-c0d0-65215f2299f5@linux.intel.com> <18e4b16c0d1c80e7e72d3c1b9656e5a6753d205e.camel@rong.moe>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-365772033-1796305134=:1363"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-365772033-1796305134=:1363
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Thu, 3 Dec 2026, Rong Zhang wrote:

> Hi Ilpo,
>=20
> On Wed, 2026-12-02 at 16:05 +0200, Ilpo J=C3=A4rvinen wrote:
> > On Wed, 2 Dec 2026, Rong Zhang wrote:
> >=20
> > > Hi Ciro,
> > >=20
> > > Thanks for working on this.
> > >=20
> > > On Tue, 2026-12-01 at 21:53 +0000, Ciro Pedrini via B4 Relay wrote:
> > > > From: Ciro Pedrini <ciro.pedrini@gmail.com>
> > > >=20
> > > > The keyboard backlight of the Lenovo Legion Pro 7 16IAX10H (2025) h=
as no
> > > > Linux support: on the test unit nothing ever lit, because the keybo=
ard
> > > > controller's brightness was 0 from the factory and nothing exposes =
it.
> > > >=20
> > > > The ITE 8258 keyboard controller (048d:c197) is the built-in keyboa=
rd and
> > > > carries a vendor protocol on feature report 0x07 (up to 960 bytes):=
 a
> > > > request, answered by reading the report back. Its hardware brightne=
ss,
> > > > 0..9, is stored in the controller and applies to every LED of the m=
achine
> > > > (keys, front strip, rear vents, lid logo). The firmware handles Fn+=
Up and
> > > > Fn+Down itself and reports the new level on vendor input report 5; =
it
> > > > reports every other set there too, the host's and unchanged ones
> > > > included.
> > > >=20
> > > > Expose the brightness as a kbd_backlight LED, :kbd_backlight, with
> > > > brightness_hw_changed for the hotkeys so that desktops show their O=
SD.
> > > > Only a change of the level is reported there, so the host's own set=
s and
> > > > Fn+Space, which come back with the level already known, are not.
> > > > Unregistering keeps the level (LED_RETAIN_AT_SHUTDOWN): switching i=
t off
> > > > would be stored by the controller.
> > > >=20
> > > > The same controller ID is used by models whose white backlight is d=
riven
> > > > by ideapad-laptop instead (Legion Y9000P IAX10: same DMI and BIOS).=
 There
> > > > the controller's op 0xD1 reads 1 instead of 0, and the driver regis=
ters
> > > > no LED, leaving the keyboard as it is.
> > > >=20
> > > > The colours stay the controller's own effects, which Fn+Space cycle=
s. The
> > > > machine's HID LampArray (048d:c193) is left to hid-generic, or to a
> > > > generic LampArray driver.
> > > >=20
> > > > Tested on the 16IAX10H (83F5) with 7.3 as a module: brightness from=
 sysfs
> > > > and KDE, the hotkeys with KDE's OSD, unbinding and rebinding.
> > > >=20
> > > > Signed-off-by: Ciro Pedrini <ciro.pedrini@gmail.com>
> > > > ---
> > > > Hi,
> > > >=20
> > > > This is v4 of the Legion keyboard backlight driver. Ilpo applied th=
e
> > > > ideapad-laptop patch (1/2 of v3), so this is only the HID driver no=
w.
> > > >=20
> > > > Short background: on my laptop the keyboard backlight never turned =
on
> > > > under Linux. The keyboard controller (048d:c197) stores a brightnes=
s from
> > > > 0 to 9 behind a vendor feature report (0x07), it was 0 from the fac=
tory,
> > > > and nothing on Linux could change it. That brightness dims every LE=
D of
> > > > the machine. Fn+Up/Down/Space are handled by the firmware, which se=
nds
> > > > the new level on a vendor input report. The driver exposes the
> > > > brightness as a kbd_backlight LED, with brightness_hw_changed for t=
he
> > > > hotkeys so the desktop OSD works.
> > > >=20
> > > > Besides the locking changes from the v3 review, v4 checks op 0xD1 i=
n
> > > > probe, as Marco suggested: the Legion Y9000P IAX10 has the same
> > > > controller ID, DMI and BIOS, but a white backlight driven by
> > > > ideapad-laptop, and reads 1 there (0 here and on Marco's 16AFR10H).=
 On
> > > > such a machine the driver registers no LED and leaves the keyboard =
as
> > > > it is. I could only test the 0 case.
> > > >=20
> > > > The other WMI codes Marco found (each brightness level and effect h=
as
> > > > its own) will follow as a separate ideapad-laptop patch on top of
> > > > Ilpo's branch.
> > > >=20
> > > > I tested it on my 16IAX10H (83F5, BIOS Q7CN77WW) with 7.3 as a modu=
le:
> > > > brightness from sysfs and KDE, the hotkeys and the OSD, Fn+Space,
> > > > unbind and rebind. It's based on pdx86 review-ilpo-next and builds =
with
> > > > W=3D1.
> > > >=20
> > > > About how this was made: I found the protocol with usbmon captures =
and
> > > > by looking at Lenovo's Windows software. I wrote the code with help=
 from
> > > > Claude Code (Claude Opus 5.5). I went through all of it and tested =
it
> > > > myself, and the patch has a short note about it below the ---.
> > > >=20
> > > > Thanks,
> > > > Ciro
> > > > ---
> > > > Changes in v4:
> > > > - Only the HID driver: the ideapad-laptop patch was applied by Ilpo=
=2E
> > > > - Locking (Rong, Marco, Sashiko): brightness set/get hold the mutex=
 for
> > > >   the whole exchange and legion_raw_command() asserts it; the level=
 is an
> > > >   atomic_t shared with raw_event (xchg, and cmpxchg to undo a faile=
d
> > > >   set); get no longer updates it, probe reads it once.
> > > > - Back to one buffer allocated in probe; no memset before the GET (=
Rong).
> > > > - Op 0xD1 is read in probe; if it isn't 0, no LED is registered (Ma=
rco,
> > > >   Rong).
> > > > - LED name ":kbd_backlight", without the vendor devicename (Marco).
> > > > - Link to v3: https://lore.kernel.org/r/20261127-legion-lighting-rf=
c-v3-0-15c55d9f15b7@gmail.com
> > > >=20
> > > > Changes in v3:
> > > > - Short reports: send only the request bytes and read only the answ=
er
> > > >   bytes, right after the request; no more 100 ms wait (Rong).
> > > > - The buffer is allocated per exchange. Not on the stack as Rong
> > > >   suggested: usbhid hands it to the USB core for DMA.
> > > > - legion_raw_command() and legion_simple_command(), and the request
> > > >   length checked against the 960-byte report with a static_assert
> > > >   (Rong).
> > > > - Out-of-range values and failed reads return errors instead of bei=
ng
> > > >   clamped or replaced; dbg messages, no hex dump (Ilpo, Rong).
> > > > - devm for hid_hw_start()/hid_hw_open() and the LED; .remove stays,
> > > >   empty, so hid-core doesn't stop the device twice (Ilpo, Rong).
> > > > - Dropped the (int) casts and the "(2025)"; comments trimmed, the o=
ne
> > > >   about HID_QUIRK_INPUT_PER_APP now says why; Kconfig help about wh=
at
> > > >   the driver does (Ilpo, Rong).
> > > > - New: only report a level change to brightness_hw_changed (see abo=
ve).
> > > > - Rebased on current pdx86 for-next; Rong's Acked-by on patch 1.
> > > > - Link to v2: https://lore.kernel.org/r/20261110-legion-lighting-rf=
c-v2-0-845726afb71c@gmail.com
> > > >=20
> > > > Changes in v2:
> > > > - Only the keyboard controller (c197) now, as Rong suggested. No
> > > >   LampArray, no colours, no lighting_mode, just a kbd_backlight LED=
=2E
> > > > - Ilpo's comments: struct with __le16 for the request, guard(),
> > > >   devm_mutex_init(), no magic numbers, includes.
> > > > - Removed the "ready" flag, its spinlock and the work item. raw_eve=
nt
> > > >   can't run during probe/remove, so it notifies the LED directly.
> > > > - Keep led_cdev.brightness in sync with the hotkeys (from the Sashi=
ko
> > > >   review).
> > > > - Moved the note about the AI tool out of the changelogs, below the=
 ---.
> > > > - Link to v1: https://lore.kernel.org/r/20261109-legion-lighting-rf=
c-v1-0-a87e1db8c5e3@gmail.com
> > > > ---
> > > > Prepared with Claude Code (Claude Opus 5.5) from measurements on th=
e
> > > > laptop (usbmon captures) and analysis of the vendor's Windows softw=
are
> > > > for interoperability; I reviewed and tested it.
> > > > ---
> > > >  MAINTAINERS                     |   1 +
> > > >  drivers/hid/Kconfig             |  12 ++
> > > >  drivers/hid/Makefile            |   1 +
> > > >  drivers/hid/hid-ids.h           |   1 +
> > > >  drivers/hid/hid-lenovo-legion.c | 331 ++++++++++++++++++++++++++++=
++++++++++++
> > > >  5 files changed, 346 insertions(+)
> > > >=20
> > > > diff --git a/MAINTAINERS b/MAINTAINERS
> > > > index ba7650cb86b0..6c622b50ac9b 100644
> > > > --- a/MAINTAINERS
> > > > +++ b/MAINTAINERS
> > > > @@ -15187,6 +15187,7 @@ F:=09Documentation/ABI/testing/sysfs-driver=
-hid-lenovo-go
> > > >  F:=09Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s
> > > >  F:=09drivers/hid/hid-lenovo-go-s.c
> > > >  F:=09drivers/hid/hid-lenovo-go.c
> > > > +F:=09drivers/hid/hid-lenovo-legion.c
> > > >  F:=09drivers/hid/hid-lenovo.c
> > > > =20
> > > >  LENOVO YOGA BOOK 9 KEYBOARD DOCK DRIVER
> > > > diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
> > > > index 2481bc01c435..336be96dcd66 100644
> > > > --- a/drivers/hid/Kconfig
> > > > +++ b/drivers/hid/Kconfig
> > > > @@ -652,6 +652,18 @@ config HID_LENOVO_GO_S
> > > >  =09S. Say M here to compile this driver as a module. The module wi=
ll be called
> > > >  =09hid-lenovo-go-s.
> > > > =20
> > > > +config HID_LENOVO_LEGION
> > > > +=09tristate "Lenovo Legion laptop keyboard backlight"
> > > > +=09depends on USB_HID
> > > > +=09depends on LEDS_CLASS
> > > > +=09help
> > > > +=09Support for the LEDs of some Lenovo Legion laptops since 2025, =
with
> > > > +=09the brightness changes initiated by predefined shortcuts (e.g.,
> > > > +=09Fn+Up/Down) reported via brightness_hw_changed.
> > > > +
> > > > +=09Say M here to compile this driver as a module. The module will =
be called
> > > > +=09hid-lenovo-legion.
> > > > +
> > > >  config HID_LETSKETCH
> > > >  =09tristate "Letsketch WP9620N tablets"
> > > >  =09depends on USB_HID
> > > > diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
> > > > index 43a8eb0f389b..713bb1c89861 100644
> > > > --- a/drivers/hid/Makefile
> > > > +++ b/drivers/hid/Makefile
> > > > @@ -78,6 +78,7 @@ obj-$(CONFIG_HID_LCPOWER)=09+=3D hid-lcpower.o
> > > >  obj-$(CONFIG_HID_LENOVO)=09+=3D hid-lenovo.o
> > > >  obj-$(CONFIG_HID_LENOVO_GO)=09+=3D hid-lenovo-go.o
> > > >  obj-$(CONFIG_HID_LENOVO_GO_S)=09+=3D hid-lenovo-go-s.o
> > > > +obj-$(CONFIG_HID_LENOVO_LEGION)=09+=3D hid-lenovo-legion.o
> > > >  obj-$(CONFIG_HID_LETSKETCH)=09+=3D hid-letsketch.o
> > > >  obj-$(CONFIG_HID_LOGITECH)=09+=3D hid-logitech.o
> > > >  obj-$(CONFIG_HID_LOGITECH)=09+=3D hid-lg-g15.o
> > > > diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> > > > index 91319aa6516d..992b9b147e95 100644
> > > > --- a/drivers/hid/hid-ids.h
> > > > +++ b/drivers/hid/hid-ids.h
> > > > @@ -773,6 +773,7 @@
> > > >  #define USB_DEVICE_ID_ITE_LENOVO_YOGA2  0x8350
> > > >  #define I2C_DEVICE_ID_ITE_LENOVO_LEGION_Y720=090x837a
> > > >  #define USB_DEVICE_ID_ITE_LENOVO_YOGA900=090x8396
> > > > +#define USB_DEVICE_ID_ITE_LENOVO_LEGION_GEN10_KBD=090xc197
> > > >  #define I2C_DEVICE_ID_ITE_LENOVO_YOGA_SLIM_7X_KEYBOARD=090x8987
> > > >  #define I2C_DEVICE_ID_ITE_LENOVO_YOGA_SLIM_7X_G11_KEYBOARD=090x83d=
b
> > > >  #define USB_DEVICE_ID_ITE8595=09=090x8595
> > > > diff --git a/drivers/hid/hid-lenovo-legion.c b/drivers/hid/hid-leno=
vo-legion.c
> > > > new file mode 100644
> > > > index 000000000000..181fe6bc0f84
> > > > --- /dev/null
> > > > +++ b/drivers/hid/hid-lenovo-legion.c
> > > > @@ -0,0 +1,331 @@
> > > > +// SPDX-License-Identifier: GPL-2.0
> > > > +/*
> > > > + * HID driver for the keyboard backlight of Lenovo Legion laptops.
> > > > + *
> > > > + * The ITE 8258 keyboard controller (048d:c197) is the built-in ke=
yboard and
> > > > + * carries Lenovo's vendor lighting protocol on feature report 0x0=
7 (up to
> > > > + * 960 bytes): a request (struct legion_msg), answered by reading =
the report
> > > > + * back with a GET_FEATURE. Requests and answers may be shorter th=
an the
> > > > + * report; the answer is ready as soon as the request has been sen=
t.
> > > > + *
> > > > + * The backlight brightness is op 0xCE (set) / 0xCD (get), 0..9, s=
tored in the
> > > > + * controller; it applies to every LED of the machine (keys, front=
 strip, rear
> > > > + * vents, lid logo). The firmware handles Fn+Up / Fn+Down itself a=
nd reports
> > > > + * the new level on vendor input report 5 (struct legion_event). I=
t reports
> > > > + * every other set the same way, also the host's and unchanged lev=
els.
> > > > + *
> > > > + * Op 0xD1 reads 0 where this brightness drives the backlight. The=
 Legion
> > > > + * Y9000P IAX10 has the same controller ID, but a white backlight =
driven by
> > > > + * ideapad-laptop, and reads 1: there the driver registers no LED.
> > > > + *
> > > > + * The colours are the controller's own effects. The LEDs can also=
 be handed
> > > > + * to the HID LampArray of the "Lenovo Lighting" device (048d:c193=
), which
> > > > + * this driver leaves to others.
> > > > + */
> > > > +
> > > > +#include <linux/atomic.h>
> > > > +#include <linux/build_bug.h>
> > > > +#include <linux/cleanup.h>
> > > > +#include <linux/container_of.h>
> > > > +#include <linux/device.h>
> > > > +#include <linux/hid.h>
> > > > +#include <linux/leds.h>
> > > > +#include <linux/lockdep.h>
> > > > +#include <linux/module.h>
> > > > +#include <linux/mutex.h>
> > > > +#include <linux/overflow.h>
> > > > +#include <linux/slab.h>
> > > > +#include <linux/string.h>
> > > > +#include <linux/types.h>
> > > > +
> > > > +#include <asm/byteorder.h>
> > > > +
> > > > +#include "hid-ids.h"
> > > > +
> > > > +#define LEGION_REPORT_ID=09=090x07
> > > > +
> > > > +#define LEGION_OP_GET_BRIGHTNESS=090xcd
> > > > +#define LEGION_OP_SET_BRIGHTNESS=090xce
> > > > +#define LEGION_OP_GET_COMPATIBILITY=090xd1
> > > > +#define LEGION_MAX_BRIGHTNESS=09=099
> > > > +
> > > > +#define LEGION_EVENT_REPORT_ID=09=090x05
> > > > +#define LEGION_EVENT_BRIGHTNESS=09=090x02=09/* set by the host, Fn=
+Up, Fn+Space */
> > > > +#define LEGION_EVENT_BRIGHTNESS_DOWN=090x03=09/* Fn+Down */
> > > > +
> > > > +/* Request, and its answer: the value is params[0]. */
> > > > +struct legion_msg {
> > > > +=09u8 report_id;
> > > > +=09u8 op;
> > > > +=09__le16 len;=09=09=09/* of params */
> > >=20
> > > You don't need the comment, but
> > >=20
> > > > +=09u8 params[];
> > >=20
> > > =09u8 params[] __counted_by(len);
> > >=20
> > > Hint: include compiler.h. This patch already depends on it because of=
,
> > > e.g., __packed.
> >=20
> > Unfortunately that won't work because the member is __le16.=C2=A0
> >=20
>=20
> Ah, you're right. I overlooked the `__le16'. Sorry for the confusion.
>=20
> > Sadly=20
> > __counted_by() cannot take expressions like __counted_by(le16_to_cpu(le=
n))=20
> > (AFAIK) so we cannot tell it to do the byte-swapping when hardening wan=
ts=20
> > to check length.
>=20
> Fortunately, __counted_by_le() and __counted_by_be() exist for exactly
> this reason, see commit ca7e324e8ad3 ("compiler_types: add Endianness-
> dependent __counted_by_{le,be}"). While they become no-op when endianness
> mismatches, annotating the struct with them could still increase test
> coverage and improve documentation.
>=20
> Ciro, please use __counted_by_le() here.

Seems the way to go. I hadn't heard about them until now. Given how few=20
hits grep finds, not a big surprise.

> > Another thing it cannot do is offsets like __counted_by(len + 2) which =
is=20

A small thinko, I meant len - 2 here.

> > common in cases that include header size into the len.
> >=20
> > Having an ability to do simple expressions like that would allow applyi=
ng=20
> > __counted_by() naturally to much wider set of scenarios, with all=20
> > hardening benefits it brings with it when hardening is compiled in.
> >=20
> > I don't know if compiler people are aware of this major limitation or n=
ot.
>=20
> I want these, too :-)

--=20
 i.
--8323328-365772033-1796305134=:1363--
