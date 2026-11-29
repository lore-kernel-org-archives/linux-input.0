Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974883;
	b=Myj6v/qtA8I6z7wUOgNIx9RKXTt93qEjfA5UivzhZQnwTORatH1DV/7+1xuXLgjZEI5c
	 lYBzg8hxQRqPANVBF91fdD41C8pPdlNVAnQHBqfi169bdPdQXe6GkW2wbotzby7UYtsxV
	 TCah/6CsAqGhBLh5fwxogidtrAbTiBzP5HbcFX/zceDwWzljVM4BPeeUByovQoQTRB1W0
	 HvUFo/7PqoxKykWOXgQ/sHnVgkDLQRGUCI1AxxP2pLlg9UdzZ4GFXuITEKuAMyu8+57DD
	 XmqNkyS9d05ihmL77TAvQZGUfIuD1FXYr8+QEF1OCPF9/W3nuGtOBUYrxoHojCoj/Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974883;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=1YFiB+sy90+8qbuGzxLcHIOmjExtwE41wtouXXDw8Yo=;
	b=k3fkJC7nZTR8nykLmh3/D2u1eQITlMYpt6oWmItEm20KqRCSmIMM1XQupO33GKfok4L2
	 xn5pu4UPqYFZi6iwyaVlpL87VuJtzIXpgbY2tmDxWX3OVOR4ByEZrteXV3vQC8vbb/A6V
	 SWNowtOiWS8YaoFOs5CzWZk4U2dIvjlelYkgG74nYv0WPezsvAyHxsSgf2mvSXzpoWfHL
	 u3RKHrnId0bO8eGIDB+9lAjhvcAWRY2zF1KYF/3uDNebUuhckrjLV3z40bbC5TeE6Q1q+
	 SipCgI+NhVe+4tB2AHGwS3Ugvz1KVv/5MNPuLD+JQ75rnXo2VoKby7V+kt4Y5vJeLHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=N3pjtRbN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2491606A323;
	Sun, 29 Nov 2026 17:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2491606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=N3pjtRbN
ARC-Seal: i=1; a=rsa-sha256; t=1795974866; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FHcIcjVMhp6DukDoK0VCzMjlFF7M+FQ3N/70/yEkWUfBLPe85yFcmgIx+J+Rpf8sy3sVVUERlNGDFznefc45sJDEDq1Ko6NMaxZ6b7CJA6Z/r0v3n7zVzCx/IOYYUwPMR1kEHAEvcSWDl5jnX4kfK5RIY2LC4IfGqJokOlutNuM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974866; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1YFiB+sy90+8qbuGzxLcHIOmjExtwE41wtouXXDw8Yo=; 
	b=PIWWIC1QNVUPzfwEjGxVLh0ApreM5g6Vx3h903JIiot+vIsM08GKhAiIBr6thvhWiCk9Jn65TCB08D2vbUeYh0e+RqrZRLZa9yJq7K+bo0omEt0JJspuBZtq09eC9qOgIiEgLzXzZF3m2g6JyHgq2lPKkOnTBKpr8HX2SZja0V8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=N3pjtRbNL99K/BVn5N5MfwssqMLiKzy+DEOl8BgVCK6t9Z4Waka5GHb4ognE43iOmYZ2YCu7vW18loOjeZTuxTdfwcIu6erL+UjYtyT2IdzBytjrPEh/DoEhNFH1QlEBExwnMrRLQ01d708TmJ5B3sLCpEYmCJoeswkTzoC+lOi888XeGkF5X4QRr5/lDG/TDj7gaeoAx52eDmsWu952aFcnBAzRCpvrBpHnckqa9aOYT62zQ3WCnSJp530lPS1s/GyxKhEVHiq+q2EjARJBMxepZkZcjhhfvY3L0GvvhHVvPY+2nBYfZ7cO/RHWxa3HJceOV2i5zvp1GObxesq0Hw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=1YFiB+sy90+8qbuGzxLcHIOmjExtwE41wtouXXDw8Yo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17959748635245.764992169899756;
	Sun, 29 Nov 2026 09:54:23 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH v5 00/13] HID: Add hid-plugin framework & convert
 hid-haptic into a generic plugin
Date: Mon, 30 Nov 2026 01:52:24 +0800
Message-Id: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XNQW7DIBCF4atErEsFA4xxVr1H1QWGIaZVTASu1
 Sry3YvTjRUvnzTfP3dWqSSq7Hy6s0JLqilPbZiXE/Ojmy7EU2ib9ai1xt7xMQU+utucPP+65sA
 1WdIgoiUTWVO3QjH9PIrvH/+7fg+f5Octs12Mqc65/D5eLnK7YyAApRRwqC+SC+5UIIOAwQV6K
 3m6vF4zsS2+wI5LceTQ+GCVcQI7PyA8cbXn6shV49SF6GyH6EV44nrHwRy5blyoTipn+4gGd3x
 d1z/PyXytfAEAAA==
X-Change-ID: 9644469a-hid-haptic-kmod-4e8e420f8e5f
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org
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
enabled, so that HID drivers can connect to it accordingly. The
framework loads the plugin module when needed. Once loaded (or if the
plugin is builtin), plugin connection only requires an RCU dereference
plusing an module refcount increment. Once connected, the plugin's
private data is initialized with its pointer stored in hid_device.

On HID driver removal, all HID plugins are automatically disconnected.
When a plugin turns out to be unsuitable for the associated HID device,
it's disconnected early to release the resources.

When a plugin is disabled, its ID maps to HID_PLUGIN_DISABLED, and calls
to the plugin helper functions are eliminated by the compiler.

With the framework, convert hid-haptic to the first plugin. After the
conversion, it connects to hid-input and becomes a generic plugin.

The first few patches fix pre-existing bugs in hid-haptic and
hid-multitouch. Then the later patches refactor hid-haptic, implement
the hid-plugin framework and finish the conversion.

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
 drivers/hid/Kconfig          |  24 ++-
 drivers/hid/Makefile         |   4 +-
 drivers/hid/hid-core.c       |   3 +
 drivers/hid/hid-haptic.c     | 444 ++++++++++++++++++++++++++++---------------
 drivers/hid/hid-haptic.h     | 181 ++++++++++++------
 drivers/hid/hid-input.c      |  50 ++++-
 drivers/hid/hid-multitouch.c |  41 +---
 drivers/hid/hid-plugin.c     | 172 +++++++++++++++++
 drivers/hid/hid-plugin.h     | 208 ++++++++++++++++++++
 include/linux/hid.h          |  25 +++
 11 files changed, 906 insertions(+), 253 deletions(-)
---
base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
change-id: 9644469a-hid-haptic-kmod-4e8e420f8e5f

Thanks,
Rong

