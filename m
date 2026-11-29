Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974968;
	b=AaP9z9nsdEhDu0Tk2eVFDD7twCXlk1S65vPQpPtQPL5EIVzBWGy8GWWO8Db7JvcemFrS
	 hF6kOfwznQ0RttAnJYLs2F1f8myiGsN14XAuTAhz8pEH61JQnisJxlV9cH3m/sP6MYzp4
	 QdZvtfSUSr1fdcpDaUYDfePNDpzgpV8YTNdieEP6Krj37A+Y7KoEeTwGzfC6qxCwRSoSZ
	 HEwT7vw9dl/Nz28OftcOza4z14zxpSrFUx50EyFZcwCbdEcD4Nt891DRD+NrV0GdtxIaM
	 /Hm98B9talDITWrBqLVirEKLy+aamGGW6ZQjQrbLGRFEeFCejSHCrP4gWbRRPPMFPJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974968;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=wFhNQ+qyKG2LY37b6XkTywXyvEmTvGjol1d3bd3rsbI=;
	b=K1JgAWwgC3wCUW0WV0ZKknh9BBjSOesYAt5FHn3/eXWD3w9n4KxM0qs3+EjYHjBXWB4m
	 PpuFODGDs5Fvxs42AKzOVpU8P41vYPH8mCnMic+TYTy2RQepV/H2sKnYEiByHfMMBT1Q8
	 EqUeTElhESzw4HDwhDzHTz814dLbBjtyMy3c4dxl/pcdhqbid0fsyVVOJvOUsdj9o2bAu
	 oY4MsIp2mL+boqpT++pcldTtrQAAU+EzxfUnfLf25cVbcOpGuScGM2eIKs91ctTX7wWCe
	 rJ2JjaZLIIoFfK31Kbu1Ae14VdPtANRpVxtysO5dYgm/Mm2vZlqEAtaIdJvcV+WjVBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=klEsqyuA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCA9606A31C;
	Sun, 29 Nov 2026 17:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCA9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=klEsqyuA
ARC-Seal: i=1; a=rsa-sha256; t=1795974880; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Lv4ooakh3qWlhRmHgVb8PPOa6lRW0TnK348j0kGpSrIdcESeaEeUzEMmA5eKpItg8Xkt1f3MYXXhjLcRj36i5E2Y7hTZhlVApEtp5FfUVaOpFDsUZNzjUj+robrrDkrmbo3vgDpj5EXFiDl9lh8nLM00XQKEsPxRHxSldJrIiDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974880; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wFhNQ+qyKG2LY37b6XkTywXyvEmTvGjol1d3bd3rsbI=; 
	b=CosAaodmNgbHpVjzl+wMi9CbjbtJR790Dcg9WP62ZPuvm4ghWFYGjw4ErBXyDdjZ13ABRX+Jk8qg9ITllRE8kYKO2SeWCVs/T3rnyfGGdFCPnz4HrJ2vCu4EzWDIR6WDfBKeKooSDoiaTEAqHtlxsHXspPThkCh1+KnaC0HwTBo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=klEsqyuAoIMPAq16M8DqO1C5rUo2ytbz47y+Pnjc5By87rOaJCbh/WoKYSpBj11A0K7xktVFQwMT5XSRN4uQmPvpzHUJ9E0gJzFgijGTXaRG4SclLria+sPdin7DXipHETrWuOpU0x9U+y5Sr8pOsaRIKfguQ2PnP6nKEzpx1X51kQaborw5s59zpTxHeq/j44X2JCa11dw6KilNp1Wnsv5COJXGmVfUtLV7nd8++0gf9wb7NG47NZHlQLcddMc7NrSqWPy49XmV9Rb8IFolIx1KLmc9WNKfmpAOsm+d/pYlcZ++3aEts3Zv72Lv6+tBV1FwqjHw4ii2C96wELpNhg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=wFhNQ+qyKG2LY37b6XkTywXyvEmTvGjol1d3bd3rsbI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974877773892.7632905013191;
	Sun, 29 Nov 2026 09:54:37 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:29 +0800
Subject: [PATCH v5 05/13] HID: Add hid-plugin framework for loadable plugin
 modules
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
Message-Id: <20261130-hid-haptic-kmod-v5-5-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Some devices support some additional HID usage pages which enhance their
capabilities. The support code for these usage pages is called "HID
plugin".

The corresponding HID driver calls functions provided by the plugin to
take the advantage of such enhancements. Without the framework, the HID
driver must have a linkage dependence on the plugin, which is not
optimal because the plugin is always loaded into memory even if no
device actually supports it.

Logically, the dependence should be reversed, i.e., the plugin should be
an optional component of the HID driver and is only loaded by the HID
driver when the device has the usage page.

Introduce hid-plugin framework for loadable plugin modules to achieve
the said logical dependence. Each plugin has a unique hid_plugin_id when
enabled, so that HID drivers can connect to it accordingly. The
framework loads the plugin module when needed. Once loaded (or if the
plugin is builtin), plugin connection only requires an RCU dereference
plusing an module refcount increment. Once connected, the plugin's
private data is initialized with its pointer stored to hid_device.

On HID driver removal, all HID plugins are automatically disconnected.
When a plugin turns out to be unsuitable for the associated HID device,
it's disconnected early to release the resources.

When a plugin is disabled, its ID maps to HID_PLUGIN_DISABLED, and calls
to the plugin helper functions are eliminated by the compiler.

When all plugins are disabled or when the plugin framework is disabled,
NR_HID_PLUGINS equals 0, and all plugin infrastructures as well as their
call sites are eliminated by the compiler. Note that in this case,
hid_device.plugins[NR_HID_PLUGINS] is still safe as it's not a flexible
array member thanks to -fstrict-flex-arrays=3. Thus, no #ifdef is added
around it.

The Kconfig option HID_PLUGIN is solely used to provide a menuconfig.
Plugins need to select HID_PLUGIN_CORE to really enable the framework.
This aims to ease the migration of existing Kconfig options, so that
olddefconfig won't accidentally disable them after the following
conversion. This also makes sure the hid-plugin framework is not built
when no plugin is enabled.

I volunteer to maintain the framework as well as plugins.

Thanks Benjamin Tissoires for the inspiration for the implementation.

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
  - HID_HAPTIC will select it in the following change, so that
    olddefconfig preserves HID_HAPTIC's value
  - HID_PLUGIN shows an empty menu yet. if-endif will be added later

Changes in v4:
- Drop synchronize_rcu() during registration as other drivers do, as
there is nothing to protect

Changes in v3:
- Add missing Return: to hid_plugin_register()'s kernel-doc (thanks
  Sashiko)
---
 MAINTAINERS              |   6 ++
 drivers/hid/Kconfig      |  16 ++++
 drivers/hid/Makefile     |   2 +
 drivers/hid/hid-core.c   |   3 +
 drivers/hid/hid-plugin.c | 169 ++++++++++++++++++++++++++++++++++++++
 drivers/hid/hid-plugin.h | 208 +++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/hid.h      |  14 ++++
 7 files changed, 418 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..6b2a4a96a333 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11902,6 +11902,12 @@ L:	linux-input@vger.kernel.org
 S:	Supported
 F:	drivers/hid/hid-playstation.c
 
+HID PLUGINS
+M:	Rong Zhang <i@rong.moe>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	drivers/hid/hid-plugin.*
+
 HID PULSAR DRIVER
 M:	Nikolas Koesling <nikolas@koesling.info>
 L:	linux-input@vger.kernel.org
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 2481bc01c435..f9f4fb4de986 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -92,6 +92,22 @@ config HID_GENERIC
 
 	If unsure, say Y.
 
+menuconfig HID_PLUGIN
+	bool "HID plugins"
+	default y
+	help
+	Support for HID plugins, which enhance associated HID drivers by
+	providing support for additional HID usage pages.
+
+	Plugins can be either builtin or modules. A plugin compiled as a module
+	is made available to HID drivers by automatically request the module
+	when the HID driver connects to the plugin.
+
+	If unsure, say Y.
+
+config HID_PLUGIN_CORE
+	bool
+
 config HID_HAPTIC
 	bool "Haptic touchpad support"
 	default n
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 43a8eb0f389b..b39ccc9a360b 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -4,6 +4,8 @@
 #
 hid-y			:= hid-core.o hid-input.o hid-quirks.o
 hid-$(CONFIG_DEBUG_FS)		+= hid-debug.o
+hid-$(CONFIG_HID_PLUGIN_CORE)	+= hid-plugin.o
+
 hid-$(CONFIG_HID_HAPTIC)	+= hid-haptic.o
 
 obj-$(CONFIG_HID_BPF)		+= bpf/
diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 4a47deb9d833..98c3b006fff9 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -34,6 +34,7 @@
 #include <linux/hidraw.h>
 
 #include "hid-ids.h"
+#include "hid-plugin.h"
 
 /*
  * Version Information
@@ -2858,6 +2859,7 @@ static int __hid_device_probe(struct hid_device *hdev, struct hid_driver *hdrv)
 			hid_device_io_stop(hdev);
 		devres_release_group(&hdev->dev, hdev->devres_group_id);
 		hid_close_report(hdev);
+		hid_plugin_cleanup(hdev);
 		hdev->driver = NULL;
 	}
 
@@ -2904,6 +2906,7 @@ static void hid_device_remove(struct device *dev)
 		devres_release_group(&hdev->dev, hdev->devres_group_id);
 
 		hid_close_report(hdev);
+		hid_plugin_cleanup(hdev);
 		hdev->driver = NULL;
 	}
 
diff --git a/drivers/hid/hid-plugin.c b/drivers/hid/hid-plugin.c
new file mode 100644
index 000000000000..f93753d3ee12
--- /dev/null
+++ b/drivers/hid/hid-plugin.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ *  HID plugin helpers
+ *
+ *  Copyright (c) 2026 Rong Zhang <i@rong.moe>
+ */
+
+#define pr_fmt(fmt) "hid-plugin: " fmt
+#define dev_fmt pr_fmt
+
+#include <linux/bug.h>
+#include <linux/cleanup.h>
+#include <linux/compiler.h>
+#include <linux/err.h>
+#include <linux/hid.h>
+#include <linux/module.h>
+#include <linux/printk.h>
+#include <linux/rcupdate.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+
+#include "hid-plugin.h"
+
+static const char * const hid_plugin_mod_names[NR_HID_PLUGINS] = {
+};
+
+static struct hid_plugin __rcu *hid_plugins[NR_HID_PLUGINS];
+
+static inline struct hid_plugin *hid_plugin_try_module_get(enum hid_plugin_id id)
+{
+	struct hid_plugin *plugin;
+
+	guard(rcu)();
+
+	plugin = rcu_dereference(hid_plugins[id]);
+	if (!plugin)
+		return NULL;
+
+	/* Is the module unloading? */
+	return try_module_get(plugin->owner) ? plugin : ERR_PTR(-ENOENT);
+}
+
+static inline struct hid_plugin *hid_plugin_request(struct hid_device *hdev, enum hid_plugin_id id)
+{
+	struct hid_plugin *plugin;
+	const char *mod_name;
+	int ret;
+
+	plugin = hid_plugin_try_module_get(id);
+	if (plugin)
+		return plugin;
+
+	mod_name = hid_plugin_mod_names[id];
+	if (WARN_ON(!mod_name)) /* Huh? Builtin plugins can't reach here. */
+		return ERR_PTR(-ENXIO);
+
+	hid_dbg(hdev, "Requesting [%d] %s\n", id, mod_name);
+
+	ret = request_module(mod_name);
+	if (ret) {
+		hid_warn(hdev, "Failed to request [%d] %s: %d\n", id, mod_name, ret);
+		return ERR_PTR(-ENXIO); /* Don't return positive error code. */
+	}
+
+	plugin = hid_plugin_try_module_get(id);
+	return plugin ?: ERR_PTR(-ENOENT);
+}
+
+void *__hid_plugin_connect(struct hid_device *hdev, enum hid_plugin_id id)
+{
+	struct hid_plugin *plugin;
+	void *priv = NULL;
+
+	if (WARN_ON(hdev->plugins[id]))
+		return ERR_PTR(-EEXIST);
+
+	hid_dbg(hdev, "Connecting to [%d]\n", id);
+
+	plugin = hid_plugin_request(hdev, id);
+	if (IS_ERR(plugin)) {
+		hdev->plugins[id] = ERR_CAST(plugin);
+		return ERR_CAST(plugin);
+	}
+
+	if (plugin->connect)
+		priv = plugin->connect(hdev);
+
+	/* Missing the callback or allocating nothing is a bug. */
+	if (WARN_ON(!priv))
+		priv = ERR_PTR(-ENOTCONN);
+	if (IS_ERR(priv))
+		module_put(plugin->owner);
+
+	hdev->plugins[id] = priv;
+	return priv;
+}
+EXPORT_SYMBOL_GPL(__hid_plugin_connect);
+
+static void hid_plugin_disconnect_with_err(struct hid_device *hdev, enum hid_plugin_id id, int err)
+{
+	struct hid_plugin *plugin;
+
+	if (IS_ERR_OR_NULL(hdev->plugins[id])) {
+		hdev->plugins[id] = ERR_PTR(err);
+		return;
+	}
+
+	hid_dbg(hdev, "Disconnecting from [%d]: %d\n", id, err);
+
+	/*
+	 * Reaching here means the HID device still holds the plugin's module
+	 * refcount and protects our access.
+	 */
+	plugin = rcu_dereference_protected(hid_plugins[id], true);
+
+	if (plugin->disconnect)
+		plugin->disconnect(hdev, hdev->plugins[id]);
+
+	module_put(plugin->owner);
+
+	kfree(hdev->plugins[id]);
+	hdev->plugins[id] = ERR_PTR(err);
+}
+
+void __hid_plugin_disconnect(struct hid_device *hdev, enum hid_plugin_id id)
+{
+	hid_plugin_disconnect_with_err(hdev, id, -EIDRM);
+}
+EXPORT_SYMBOL_GPL(__hid_plugin_disconnect);
+
+/* Not exported. Internal use only. */
+void __hid_plugin_cleanup(struct hid_device *hdev)
+{
+	for (int i = 0; i < NR_HID_PLUGINS; i++)
+		hid_plugin_disconnect_with_err(hdev, i, 0);
+}
+
+int __hid_plugin_register(enum hid_plugin_id id, struct hid_plugin *plugin)
+{
+	/*
+	 * The corresponding plugin is the only writer of hid_plugins[id], so
+	 * there is no need to protect the our access during registration, as
+	 * any reader in prior must have got NULL, i.e., there is nothing to
+	 * protect or synchronize.
+	 *
+	 * However, try our best to do some sanity checks.
+	 */
+	if (WARN_ON(rcu_access_pointer(hid_plugins[id])))
+		return -EEXIST;
+
+	pr_debug("Registering [%d]\n", id);
+
+	rcu_assign_pointer(hid_plugins[id], plugin);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(__hid_plugin_register);
+
+void __hid_plugin_unregister(enum hid_plugin_id id, struct hid_plugin *plugin)
+{
+	if (WARN_ON(rcu_access_pointer(hid_plugins[id]) != plugin))
+		return;
+
+	pr_debug("Unregistering [%d]\n", id);
+
+	rcu_assign_pointer(hid_plugins[id], NULL);
+	synchronize_rcu();
+}
+EXPORT_SYMBOL_GPL(__hid_plugin_unregister);
diff --git a/drivers/hid/hid-plugin.h b/drivers/hid/hid-plugin.h
new file mode 100644
index 000000000000..b4a790bdeb86
--- /dev/null
+++ b/drivers/hid/hid-plugin.h
@@ -0,0 +1,208 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ *  HID plugin helpers
+ *
+ *  Copyright (c) 2026 Rong Zhang <i@rong.moe>
+ */
+
+#ifndef __HID_PLUGIN_H
+#define __HID_PLUGIN_H
+
+#include <linux/build_bug.h>
+#include <linux/compiler.h>
+#include <linux/err.h>
+#include <linux/hid.h>
+#include <linux/init.h>
+#include <linux/module.h>
+
+/**
+ * struct hid_plugin - HID plugin
+ *
+ * @owner:	Plugin's owner module
+ * @connect:	Called on plugin connection to initialize the plugin's private
+ *		data. Usually the private data needs store a pointer to the
+ *		plugin itself.
+ * @disconnect:	Called on plugin disconnection (optional, the private data is
+ *		always freed by the framework).
+ */
+struct hid_plugin {
+	struct module *owner;
+	void *(*connect)(struct hid_device *hdev);
+	void (*disconnect)(struct hid_device *hdev, void *priv);
+};
+
+void *__hid_plugin_connect(struct hid_device *hdev, enum hid_plugin_id id);
+void __hid_plugin_disconnect(struct hid_device *hdev, enum hid_plugin_id id);
+void __hid_plugin_cleanup(struct hid_device *hdev);
+int __hid_plugin_register(enum hid_plugin_id id, struct hid_plugin *plugin);
+void __hid_plugin_unregister(enum hid_plugin_id id, struct hid_plugin *plugin);
+
+/**
+ * hid_plugin_is_enabled() - Check if a plugin is enabled
+ * @id: Unique ID of the desired HID plugin, must be a constant expression
+ *
+ * Return: Boolean.
+ */
+static __always_inline bool hid_plugin_is_enabled(enum hid_plugin_id id)
+{
+	BUILD_BUG_ON(!__builtin_constant_p(id) || id >= NR_HID_PLUGINS || id < HID_PLUGIN_DISABLED);
+
+	return id != HID_PLUGIN_DISABLED;
+}
+
+/**
+ * hid_plugin_to_priv() - Retrieve a plugin's private data
+ * @hdev: HID device
+ * @id: Unique ID of the HID plugin
+ *
+ * Retrieve the private data of a connected HID plugin.
+ *
+ * Context: Any context. Concurrent calls to hid_plugin_connect() or
+ * hid_plugin_disconnect() are forbidden, see also the said methods' context.
+ *
+ * Return: Pointer to the private data of the HID plugin. NULL if the plugin has
+ * not been connected. ERR_PTR() if the plugin is disabled, disconnected early,
+ * or failed to connect.
+ */
+static __always_inline void *hid_plugin_to_priv(struct hid_device *hdev, enum hid_plugin_id id)
+{
+	if (!hid_plugin_is_enabled(id))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	return hdev->plugins[id];
+}
+
+/**
+ * hid_plugin_connect() - Connect a plugin to an HID device
+ * @hdev: HID device
+ * @id: Unique ID of the HID plugin
+ *
+ * Connect the plugin to @hdev with the plugin's module refcount incremented.
+ * The module will be loaded when required. The plugin's private data is
+ * initialized on success.
+ *
+ * Must call hid_plugin_to_priv() in prior to try retrieving the plugin's
+ * private data, and only call this when it turns out to be not connected.
+ *
+ * Context: Process context. Can only be called while probing @hdev driver.
+ *
+ * Return: Pointer to the private data of the HID plugin, or ERR_PTR(). In the
+ * latter case, subsequent calls to hid_plugin_to_priv() also returns ERR_PTR()
+ * to prevent further attempts to connect.
+ */
+static __always_inline void *hid_plugin_connect(struct hid_device *hdev, enum hid_plugin_id id)
+{
+	if (!hid_plugin_is_enabled(id))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	return __hid_plugin_connect(hdev, id);
+}
+
+/**
+ * hid_plugin_disconnect() - Disconnect a plugin from an HID device early
+ * @hdev: HID device
+ * @id: Unique ID of the HID plugin
+ *
+ * Disconnect a connected HID plugin from @hdev, and decrement the plugin's
+ * module refcount. Calling this when the plugin is not currently connected is a
+ * no-op, except that ERR_PTR(-EIDRM) is still propagated (see below).
+ *
+ * Usually plugins are automatically disconnected by the HID core. This is
+ * provided to disconnect a plugin to release resources early, e.g., when the
+ * plugin is unsuitable for @hdev. After disconnection, the plugin's private
+ * data is freed and any subsequent calls to hid_plugin_to_priv() will return
+ * ERR_PTR(-EIDRM) to prevent further attempts to connect.
+ *
+ * Context: Any context outside the plugin module. Can only be called while
+ * probing or removing @hdev driver.
+ */
+static __always_inline void hid_plugin_disconnect(struct hid_device *hdev, enum hid_plugin_id id)
+{
+	if (!hid_plugin_is_enabled(id))
+		return;
+
+	__hid_plugin_disconnect(hdev, id);
+}
+
+/**
+ * hid_plugin_cleanup() - Disconnect all plugins from an HID device
+ * @hdev: HID device
+ *
+ * Disconnect all connected HID plugins from @hdev. Unlike
+ * hid_plugin_disconnect(), this permits (or reenables) further connection
+ * attempts.
+ *
+ * Context: Any context. Called while HID core is removing @hdev driver.
+ * Plugins should use hid_plugin_disconnect() instead.
+ */
+static __always_inline void hid_plugin_cleanup(struct hid_device *hdev)
+{
+	if (!NR_HID_PLUGINS)
+		return;
+
+	__hid_plugin_cleanup(hdev);
+}
+
+/**
+ * hid_plugin_register() - Register a plugin
+ * @id: Unique ID of @plugin
+ * @plugin: Pointer to the HID plugin
+ *
+ * Context: Any context.
+ *
+ * Return: 0 on success, or an error.
+ */
+static __always_inline int hid_plugin_register(enum hid_plugin_id id, struct hid_plugin *plugin)
+{
+	BUILD_BUG_ON(!hid_plugin_is_enabled(id));
+
+	return __hid_plugin_register(id, plugin);
+}
+
+/**
+ * hid_plugin_unregister() - Unregister a plugin
+ * @id: Unique ID of @plugin
+ * @plugin: Pointer to the HID plugin
+ *
+ * Context: Process context.
+ */
+static __always_inline void hid_plugin_unregister(enum hid_plugin_id id, struct hid_plugin *plugin)
+{
+	BUILD_BUG_ON(!hid_plugin_is_enabled(id));
+
+	__hid_plugin_unregister(id, plugin);
+}
+
+/*
+ * Usage:
+ *
+ *	struct hid_foo_plugin {
+ *		struct hid_plugin hp;
+ *		void (*bar)(struct hid_device *hdev);
+ *	};
+ *
+ *	static struct hid_foo_plugin hid_foo_plugin = {
+ *		.hp = {
+ *			.owner = THIS_MODULE,
+ *			.connect = foo_plugin_connect,
+ *			.disconnect = foo_plugin_disconnect,
+ *		},
+ *		.bar = hid_foo_bar,
+ *	};
+ *	module_hid_plugin(hid_foo, HID_PLUGIN_FOO, &hid_foo_plugin.hp);
+ *
+ * Must also update hid_plugin_id and hid_plugin_mod_names.
+ */
+#define module_hid_plugin(_name, _id, _plugin)		\
+static int __init hid_plugin_##_name##_init(void)	\
+{							\
+	return hid_plugin_register(_id, _plugin);	\
+}							\
+subsys_initcall(hid_plugin_##_name##_init);		\
+static void __exit hid_plugin_##_name##_exit(void)	\
+{							\
+	hid_plugin_unregister(_id, _plugin);		\
+}							\
+module_exit(hid_plugin_##_name##_exit)
+
+#endif /* __HID_PLUGIN_H */
diff --git a/include/linux/hid.h b/include/linux/hid.h
index 8d17b741638c..2444aabcb604 100644
--- a/include/linux/hid.h
+++ b/include/linux/hid.h
@@ -15,6 +15,7 @@
 
 
 #include <linux/bitops.h>
+#include <linux/build_bug.h>
 #include <linux/types.h>
 #include <linux/slab.h>
 #include <linux/list.h>
@@ -22,6 +23,7 @@
 #include <linux/timer.h>
 #include <linux/workqueue.h>
 #include <linux/input.h>
+#include <linux/kconfig.h>
 #include <linux/semaphore.h>
 #include <linux/mutex.h>
 #include <linux/power_supply.h>
@@ -671,6 +673,16 @@ struct hid_battery {
 struct hid_driver;
 struct hid_ll_driver;
 
+enum hid_plugin_id {
+	HID_PLUGIN_DISABLED	= -1,
+
+	NR_HID_PLUGINS,
+};
+
+#if !IS_ENABLED(CONFIG_HID_PLUGIN_CORE)
+static_assert(NR_HID_PLUGINS == 0);
+#endif
+
 struct hid_device {
 	const __u8 *dev_rdesc;						/* device report descriptor */
 	const __u8 *bpf_rdesc;						/* bpf modified report descriptor, if any */
@@ -752,6 +764,8 @@ struct hid_device {
 #ifdef CONFIG_HID_BPF
 	struct hid_bpf bpf;						/* hid-bpf data */
 #endif /* CONFIG_HID_BPF */
+
+	struct hid_plugin_private *plugins[NR_HID_PLUGINS];
 };
 
 void hiddev_free(struct kref *ref);

-- 
2.55.0

