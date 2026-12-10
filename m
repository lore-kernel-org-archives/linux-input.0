Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796925842;
	b=PJvF/omEBY+QntPk/xPMlXJ2O/T1KcevaUdzQ6r+CS16jHA+LOA9qj91yjfhrXWv56LE
	 UKgJ7rFU7CPGCzHioVJIOcH0SuVUJ2DOyt4f5hGS+fPkEft1w8SxYEUWExXRMC3LtJsoK
	 gtfEnyO3HBGdoxgATqCgmuoGPCR4s+2ej/L4msE1WvOwJ1lL+MAXuSnQRzDtT3yVZ7lfj
	 DzSKTYLqxxqU6lg6FAC+WRQOAkForNY7SanREw3pRKqdY+UORpN8sGW5kegef4w0+NBJi
	 lA9UUGg8WdR27X8xFk8CwnpdG3PzO990r1v+GnUcGXDugBYZy3jfWPzLDE1sgSpa/Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925842;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=7PTo/4XNkHOlzdtDZP9OhF8VnQFD4Z4iY+/qmpY6xV8=;
	b=cG6ISnrS6N1drU0kqh8MyilgjV0lR+knaCFSE8a7taMzqfTdI3Bl6FohBYdVIiHYPxV9
	 NK1Fnl6VbU7QImwA936XpPxhoFiQGmUnUYsmvv+PSC0cRyeVwm83IbveeNcSLeZPyjCEb
	 Mve9dnS5z7jPPpNYTP+18Z0Z8+ymComuB04hUK6KEppg7GuhPxUidQffqVadWf0ab9dj4
	 sGANDx7tcu1AOp1VPtpaYwI8mpaPS1B03Nbm2YucdbOfyLalA15p/9v0KCA9AhlDE7U0H
	 HlBfyZVQpgupGAyzMZ0ZnodMbZ9hpsQG6EQlYjU2RPA1yX+bB8fWsgmdETG7fNAP2oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ZrQx88JD;
	arc=fail smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BA1606A681;
	Thu, 10 Dec 2026 18:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BA1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ZrQx88JD
ARC-Seal: i=1; a=rsa-sha256; t=1796925819; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KvuytxtOkracnNEbcnuhPPaXojgK6HerQTMYU24/iLzJhfxoIsXbMpu3T3YFNYdeBJ5Vl/6eX7y2y0d0RFs4eIM3xit3+RVPbOOM1GKkw2yVpXCBFJbRInH6X+63Ojd/8HS3GvzMJqkq2HoGnmXbwZ+0CDdq9TL03N4L8TX/6bE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925819; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=7PTo/4XNkHOlzdtDZP9OhF8VnQFD4Z4iY+/qmpY6xV8=; 
	b=LGoVIuuWlFS55ARVAaaV/Esnzh341qouffDNMqrzB3BwCrM1r0Vbyd3ZMFbeemUltloSWHLTaWpT0hkyq0VSLEDDGVraw3McgpfXJCWt5mwKszMI6TuM82JTk7kKbMOCPLOJnIJ76yb4/oaogJpozpw3Ei8yXPmIKy1hSeEKEjE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=ZrQx88JDz3jjdQ7p4OvDJr9BYwVeKBXDDZAn1pwGHoAbugkdEbdamr4pC0ZkIJ/wEvkA/ngdEjKATx2qoI/rS1H4+JdGef6FClak6xwuce5acc0eckoCCzLPxR4PxdYaepcL4LST3Q4juY7CziVLYVzemaIy2yc2td9VT8IttrtUjZsZsNGVUwF2lDVcwo9mmunV0PmI5AKlNm73bJEgqH64exMp98oSvAVAEl+ETIyxLcwcag+zONLgoE9eEgIsfqyKRpWbDvtytiLbfGjvxiwfFFkbzRpvekSOFezfBL5M142Yv7XpEndbqEtO+WvM/k0HUTCl4AZH6CM1KPudew==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=7PTo/4XNkHOlzdtDZP9OhF8VnQFD4Z4iY+/qmpY6xV8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925816630782.5307526048049;
	Thu, 10 Dec 2026 10:03:36 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH v8 00/15] HID: Add hid-plugin framework & convert
 hid-haptic into a generic plugin
Date: Fri, 11 Dec 2026 02:01:10 +0800
Message-Id: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23OQW7DIBAF0KtErEsFDAy4q96j6gLDENMqdmS7V
 qvIdy9OF0V2ll+a9+ff2ERjpom9nG5spCVPeehLcE8nFjrfn4nnWDJrUGuNjeddjrzz1zkH/nk
 ZItfkSCuRHJnEirqOlPL3vfHt/S9PX+0HhXmr2S66PM3D+HN/ucjtjimhUEqhDu2L5IJ7iGRQY
 fSRXsehPz9fBmJb+aIqLsWRq8JbB8YLtKFFteNQczhyKJxsTN5ZxCDijuuKK3PkunABVoJ3TUK
 DO24qDg/Gm8J1IyBZiC74sOP4z5V4MB4Lb4yXykLbkBY7bmuOR24LByKvrQDjoB6/rusvPQJxA
 zkCAAA=
X-Change-ID: 9644469a-hid-haptic-kmod-4e8e420f8e5f
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Several weeks ago, I bought a Logitech MX Master 4 with haptic feedback.
The hid-haptic already supports the Haptic usage page, but it only works
with hid-multitouch. I am also working on adding support for the
LampArray usage page recently [1].

The two drivers have a common characteristic, i.e., they targets
specific HID usage pages instead of specific devices. This leads to
additional linkage dependences because the device drivers need to call
functions provided by the usage page drivers.

Logically, the dependence should be reversed, i.e., a usage page driver
should be an optional component of the associated device driver and is
only loaded by the device driver when the device has the usage page.

Introduce hid-plugin framework for loadable plugin modules to achieve
the said logical dependence. Each plugin has a unique hid_plugin_id when
enabled, so that HID drivers can connect to it accordingly.

Plugins can be either builtin or modules. A plugin module is requested
asynchronously when a HID device tries to use it. If the module is not
available yet, the device is probed without the plugin and reprobed once
the plugin registers itself. The reprobe procedure is inspired by commit
c17a7476e4c4 ("HID: core: rewrite the hid-generic automatic unbind").

Once a plugin is fully loaded (or if the plugin is builtin), subsequent
plugin connection attempts only require RCU dereferences and module
refcount increments, without the need of requesting a module.

The plugin's private data is automatically initialized on connection
with its pointer stored into hid_device. Disconnection also frees it
automatically. When the HID device is about to finish probe, unbound
plugins are automatically disconnected, and HID driver removal
disconnects all plugins. When a plugin turns out to be unsuitable for
the associated HID device, it can also be disconnected early to prevent
further use of the plugin.

When a plugin is disabled, its ID maps to HID_PLUGIN_DISABLED, and calls
to the plugin helper functions are eliminated by the compiler.

With the framework, convert hid-haptic to the first plugin. After the
conversion, it connects to hid-input and becomes a generic plugin.

The first few patches fix pre-existing bugs in the input core, ff core,
hid-haptic and hid-multitouch. Then the later patches refactor
hid-haptic, implement the hid-plugin framework and finish the
conversion. Finally, generalize hid-haptic.

I volunteer to maintain the framework as well as its plugins, including
hid-haptic and future ones.

Thanks Benjamin Tissoires for the inspiration for the implementation.

[1]: I know Texudo folks are working on adding hid-lamparray to connect
it to hid-generic. I am not in favor of their design, so I decided to
write a new one. In my local tree, I've had an independent
implementation with HIDRAW sniff, autonomous mode as an LED trigger,
RGB/non-RGB LampArray support, per-key LED device support, etc. I will
submit it once this series settles.

Suggested-by: Benjamin Tissoires <bentiss@kernel.org>
Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc35inqda3exwzs3tk3ff@oagat6g46zto/
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v8:
- Add several new patches to address Sashiko's concern
- Rephrase commit messages (thanks Sashiko)
- Check hid_has_ff_input() on every hidinput until an FF device is
  found, instead of only on the first one, so a driver registering EV_FF
  on a later input device is not overwritten (ditto)
- Test hid_usage_map in hid_haptic_plugin_bound() since it is cleared
  last (ditto)
- Simplify some condition checks (ditto)
- Fetch each unique report once when it is first collected in the
  feature mapping callback, instead of in hid_haptic_init(). This keeps
  the GET_REPORT where it has always been and avoids the race between
  hid_device_io_start() and a previously registered and opened input
  device (ditto)
- Match the hid-input device's original application usage against
  manual_trigger_report->application (ditto)
- Link to v7: https://patch.msgid.link/20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe

Changes in v7:
- Skip haptic/PIDFF registration in hidinput_connect() if the driver
  (e.g., hid-multitouch) manages haptic (thanks Sashiko)
- Link to v6: https://patch.msgid.link/20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe

Changes in v6:
- Rebase on top of hid/for-next
- Name hid-haptic's workqueue with the input device's kobject name to
  fix name collision and WQ_NAME_LEN warning
- Fix inverted td->is_haptic_touchpad check (thanks Sashiko)
- Use request_module_nowait() instead of request_module(), as the latter
  can't be used within aysnc context where some i2c-hid drivers add
  devices
- Disconnect unbound plugins automatically by consulting the
  newly-introduced bound() callback
- Free plugins' private data in their disconnect() callback for correct
  semantics, i.e., release resources wherever they were allocated
- Check mandatory callbacks on registration
- Add device_lock_assert() annotations
- Constify struct hid_plugin
- Do not attach haptic FF to unpopulated input (thanks Sashiko)
- Prefer PIDFF over hid-haptic
- Update the Kconfig help string to reflect the fact that hid-haptic
  becomes generic
- Link to v5: https://patch.msgid.link/20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe

Changes in v5:
- Manage HID plugins' private data in the framework
- Disconnect all connected HID plugins on HID driver removal
- Add debug printk()s to track (dis)connection and (un)registration
- Only use HID_PLUGIN to build Kconfig menuconfig, rather than having
  plugins depend on it
  - Enable HID_PLUGIN by default to ease Kconfig migration
  - Build the hid-plugin framework only if HID_PLUGIN_CORE is selected
  - HID_HAPTIC selects it, so that olddefconfig preserves HID_HAPTIC's
    old value
- Connect hid-haptic to hid-inpput
- Convert hid-haptic to a generic plugin
- Add a quirk flag for Logitech MX Master 4
- Link to v4: https://patch.msgid.link/20261125-hid-haptic-kmod-v4-0-03713a89f656@rong.moe

Changes in v4:
- Drop get_device()/put_device() and try_module_get()/module_put()
  completely, as they are needless now (thanks Dmitry Torokhov)
- Drop synchronize_rcu() during registration as other drivers do, as
  there is nothing to protect
- Link to v3: https://patch.msgid.link/20261113-hid-haptic-kmod-v3-0-e7dfa8766c0d@rong.moe

Changes in v3:
- Correct the Fixes: tag of PATCH 4 (thanks Sashiko)
- Add missing Return: to hid_plugin_register()'s kernel-doc (ditto)
- Fix the return value of hid_haptic_connected_to_input() when
  hid-haptic is disabled (ditto)
- Link to v2: https://patch.msgid.link/20261110-hid-haptic-kmod-v2-0-b835a067cb62@rong.moe

Changes in v2:
- Reject touchpad applications with non-force units (thanks Sashiko)
- Only call runtime methods if the event source is the same input device
  as the stored one (ditto)
- Rebase on top of v7.4-rc2 due to the devm_kzalloc_obj() changes
- Link to v1: https://patch.msgid.link/20261102-hid-haptic-kmod-v1-0-a3de5626dade@rong.moe

---
Rong Zhang (15):
      Input: Destroy force feedback device in input_free_device()
      Input: ff-core - Do not overwrite existing event and flush handlers
      HID: haptic: Get rid of input_ff_destroy() in error paths
      HID: haptic: Fix use-after-free when draining workqueue
      HID: haptic, multitouch: Check haptic prerequisite properly
      HID: Add hid-plugin framework for loadable plugin modules
      HID: haptic: Convert to a loadable plugin module
      HID: haptic: Adopt pr_fmt, dev_fmt and hid_*() printk helpers
      HID: Add Ordinal page defines
      HID: haptic: Handle list reports separately and make auto trigger optional
      HID: multitouch: Do not filter output reports
      HID: haptic: Decouple from hid-multitouch and support other devices
      HID: haptic: Add quirk table
      HID: haptic: Add HID_HAPTIC_QUIRK_NO_RETRIGGER to disable retriggering
      HID: haptic: Add quirk flag for Logitech MX Master 4

 MAINTAINERS                  |   7 +
 drivers/hid/Kconfig          |  36 +++-
 drivers/hid/Makefile         |   4 +-
 drivers/hid/hid-core.c       |   6 +
 drivers/hid/hid-haptic.c     | 464 ++++++++++++++++++++++++++++---------------
 drivers/hid/hid-haptic.h     | 184 +++++++++++------
 drivers/hid/hid-input.c      |  46 ++++-
 drivers/hid/hid-multitouch.c |  49 ++---
 drivers/hid/hid-plugin.c     | 331 ++++++++++++++++++++++++++++++
 drivers/hid/hid-plugin.h     | 259 ++++++++++++++++++++++++
 drivers/input/ff-core.c      |  10 +-
 drivers/input/input.c        |   2 +
 drivers/input/misc/uinput.c  |  17 +-
 include/linux/hid.h          |  25 +++
 14 files changed, 1168 insertions(+), 272 deletions(-)
---
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 9644469a-hid-haptic-kmod-4e8e420f8e5f

Thanks,
Rong

