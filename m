Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236452;
	b=tKiadU08UUCaL9sAB+V3TRKqIqYfErmXaBoTWxYeKhX73ylvYXSaylQUaxMPPyIA+eHw
	 QkdOSBt87kldbcwinJz2GXT2bSLVpN+3BHAKMPcfrSH+s5Nd6e/pa9K3LxN93ZaNd/8WI
	 P1OTop03Bzr9mzlUwmVNtkUBY87fD1bpRFxBKngGFlzk0bO8kzpzYmu4e6lLzALjtJ/6z
	 zgrYIReeNob16JnqTFEv5lHR0JIHitG/wEJzH9qciFw23dumcDoW1GFQVdBF6EqfSVdMC
	 R2Y39CLvaaawjpPBz5qWSf/oBDkSL+MAEhY4Z6xXfaiuIol+ZHurl3kizRrYBL3Td7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236452;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=wOaw48M/wtWBImicbGDHUzUMa+0vHE0e0YqBMvVmzwY=;
	b=22PJ/YGXo9Dk1SpI81bx4s439ZVoVBozqn7541sfi4I/3ZMWOsDO6OEtA6DxiW0m/D/J
	 PPWAxtkTmUvuqAeIRaH19sTCO9V3uqaYQx/iVuSNM56KAat5yzCndy/2L0CqdPkL2snIl
	 fPWaGHu4AdAxnDW7+jw+GLZ5iLfGPR2YyrM542ksuobP2sySEXkEDjVSTLtF2/Pnpreoz
	 ySzWZxRgv4IagXeBhGUaAe4ybW/F/mvdIqiua96p0HXdnXQaG5te43KrSRR30FakE/oNA
	 iufBPpr/Q9FlkA0oigN21sH7i5RK4u5QL7BJNKVtqtLdOqucWq1GhD1hR5voWA9IUAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=lJtV6qBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6179A606A684;
	Wed,  2 Dec 2026 18:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6179A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=lJtV6qBV
ARC-Seal: i=1; a=rsa-sha256; t=1796236427; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=P57vZgOA3k6/7oVt7iPA3ImOHMCO0aCGDkMrgyusgpX55SkDpOStSbtpmSz/zKxpibo+PbxdadMOfJJF7Ez3jzw6lwpL1OxPEdMt8uXnLHtWfO/aoBg1EWluWQjbey6RAFwNNWt9NaGuFN4I8Tjz8TiFOPYZ93bM8SaqOBAGLHQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236427; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wOaw48M/wtWBImicbGDHUzUMa+0vHE0e0YqBMvVmzwY=; 
	b=HRqAXvZ+pPU3t2rDBVSN93AiC8pYuETTYlnrMQZjt7WvGko/I27MNzWpWjcK2lJO8OVdLoYjkCv4VdhNeQF4dBDfFOqOtyiQcjUlfWz9jviEqlDJkdJlLBXWowCA7rV22s8jc97PK1oNV/LYGT3tVOUTkaoLlllbHL9nC2LYjx8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=lJtV6qBVAwkRoUCNddYDYTfBg2r2z4jpGrOlF1HEgvKVVb2TZ1st8H6I/SnRGCN3nwQwZ0FvxlXj57fXzQPv750OTOOB4qRLFgzikYEGJAVvyqJapBNmrXJrDWQkOtk6SHmIXazMGFZC02O7c4trp2QwbxUoseOz1vFoQ9jMZOqzlGaHhF4joULSUZihEGaCTZx5fqYP5EcJjKkGaZRJct7oFXNrPRzyRunsgI1YknkzeDBgHBPrGK7WK2afVwasAf4qQj21Y8nPvKPEunSOTz+Lv+6ofI8jd+ggJURynCUOyZQDX6h37cmqisNfqZezhCW60JGYpmM2+jG/udoh0w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=wOaw48M/wtWBImicbGDHUzUMa+0vHE0e0YqBMvVmzwY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236424226573.6229083636102;
	Wed, 2 Dec 2026 10:33:44 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH v6 00/13] HID: Add hid-plugin framework & convert
 hid-haptic into a generic plugin
Date: Thu, 03 Dec 2026 02:33:16 +0800
Message-Id: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23OTW7DIBAF4KtErEvF7xh31XtUWWAYYlrFROBaq
 SLfvTjdILvLJ73vzTxIwRyxkLfTg2RcYolpqgFeTsSNdrogjb5m0oNSCnpLx+jpaG9zdPTrmjx
 VaFAJFgzqQKq6ZQzx/lz8OP/l8j18opu3ma0xxjKn/PM8ufCtRwQTwDkTh/WFU0at9KhBgLce3
 3OaLq/XhGQbX0TDOTtyUflgpLYMOjeA2HHZcnnksnLsfLCmA3DM77hquNBHripnsuPSmj6Ahh3
 XDZf/PK8rVz2ToZPeOOsavq7rLwaR5vm7AQAA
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

The first few patches fix pre-existing bugs in hid-haptic and
hid-multitouch. Then the later patches refactor hid-haptic, implement
the hid-plugin framework and finish the conversion. Finally, generalize
hid-haptic.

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
Rong Zhang (13):
      HID: haptic: Get rid of input_ff_destroy() in error paths
      HID: haptic: Fix use-after-free when draining workqueue
      HID: haptic, multitouch: Check haptic prerequisite properly
      HID: haptic: Postpone GET_REPORT to init
      HID: Add hid-plugin framework for loadable plugin modules
      HID: haptic: Convert to a loadable plugin module
      HID: haptic: Adopt pr_fmt, dev_fmt and hid_*() printk helpers
      HID: Add Ordinal page defines
      HID: haptic: Handle list reports separately and make auto trigger optional
      HID: haptic: Decouple from hid-multitouch and support other devices
      HID: haptic: Add quirk table
      HID: haptic: Add HID_HAPTIC_QUIRK_NO_RETRIGGER to disable retriggering
      HID: haptic: Add quirk flag for Logitech MX Master 4

 MAINTAINERS                  |   7 +
 drivers/hid/Kconfig          |  34 +++-
 drivers/hid/Makefile         |   4 +-
 drivers/hid/hid-core.c       |   6 +
 drivers/hid/hid-haptic.c     | 458 +++++++++++++++++++++++++++++--------------
 drivers/hid/hid-haptic.h     | 181 +++++++++++------
 drivers/hid/hid-input.c      |  40 +++-
 drivers/hid/hid-multitouch.c |  41 +---
 drivers/hid/hid-plugin.c     | 304 ++++++++++++++++++++++++++++
 drivers/hid/hid-plugin.h     | 257 ++++++++++++++++++++++++
 include/linux/hid.h          |  25 +++
 11 files changed, 1105 insertions(+), 252 deletions(-)
---
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 9644469a-hid-haptic-kmod-4e8e420f8e5f

Thanks,
Rong

