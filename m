Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020304;
	b=HdgVOfjn5ZShA9tBt+mMD4rvsFWzKe16F248hY879pUVJiAXOaQTlwmHwwYIo39RroOF
	 47oz9HAEk6qWJGe2VbfKakZTLfdJyQLdGxztjAEksi+DhR3UMYUCNTlGshYjcBdoGmtLG
	 h7Nu/h4EB9uPUFuaNwVZqNuYQGWRNK+nrPg9jwAQb9enROIvXetOK38dDlWrOmCFJu2zl
	 zYtxLn+tJBT4AfaHey3cnJxu3Z6SLIvITxwkesd45hqlFHNsVpZ7pIWVgKzegNVqAaLJY
	 Qx9UpAu6VsCfP6M+Qk9cGXOPFoDxaE+3f+GGXyQMF0aR7H/M8wdc5ZQKGZSxwbEX/Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020304;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MspoJs+PF3wFVltM3e3KoA3c/yVViWnEpAhLRAaoKac=;
	b=B4JJR3zUei730wWder75Hz1Plh7eOBngoLU4Qk5JhN0LLRtOnmA47+0eIANJZerURLVP
	 qB87AJlCzL/Q8Hh/Q9enFJ76+ZxsmJBH9x9gnYvXedwsCCyyD3UteybA060cfTcF6D5EH
	 CqlNWFcgbn5tChFPVD3kUZXJaAzFzcvhz/Thon0oCDDxlQfckOeVuDfFR7Uo70iq2FYlc
	 VJ8BX+65Y3f8+aKdsL9SNu8fg2NEkb6njtS3TxFXnX6nRiA3F5OhiYAfOMtV/asGBDwVR
	 szlOEGKr0oZYYWV9wcr/wQo1XcUMFVNc2/OmSb0kkMhril4NU0b4HFzwJYOPxbgcxTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBv3pWd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A01A606A69A;
	Fri, 11 Dec 2026 20:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBv3pWd+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020304;
	b=Bf9wpwMiN5QkeJXd2clOhZy+BL95viR4i/d1E5d4U5XfC3sdbkHy/OWnTL/PXVoPPARS
	 yqZvxArxVXtMw+j06c6LzKLr1zuzBiViUbNJoLUlUegk0O4akD/fscMCUHoweOULlvTsa
	 JaB2NAPto0DOSQtjfbJHutqOadgWkHcTrmXmaXfYhtP8o0iliNuXmAKKnxsF5dRv90bc+
	 g85A0jtO2kFdViuWFlaD/su5wyiV3GJykTIDZPyrqkbPpieFJYrXfTRs0700U3hIW5Rcu
	 G+emaODux6F/Rnb6PIrfkK3bJa9T0MlAzvziT+ZL9PPENkdWc8odkZx8x9uTxR/AGrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020304;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MspoJs+PF3wFVltM3e3KoA3c/yVViWnEpAhLRAaoKac=;
	b=KwIUTxYy5aFQrxTmwv4IbiB9il3O567JeM6zc+aayydC1/1er7R0crd5KY+4nl25KJjA
	 bCH8Se4trUvTWa1enHs0WKjkERK35URQf/onlHQJDiFGNKGGuSZ5AzU5Oxs3sjzRrXA43
	 K/SWzkIYuT03IwpLU09zef5sBU5HMET2iuCkROfaQO0Zdjy4p56yv2i3FesVB0J0whOcl
	 2ECZvKwmPD8z6Sri26DegugKs02ePNlMe0ZoPq0wr74IJU2Kwr6GujBo5iCpUMzw/9xiv
	 nYifqQR4ISmnzIkI7sYBGr6oaMh7CovyYdbP95flpBgNzL7y8S/52wd2DiY/TC1GD6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 453F11F01562;
	Fri, 11 Dec 2026 20:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020304;
	bh=MspoJs+PF3wFVltM3e3KoA3c/yVViWnEpAhLRAaoKac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gBv3pWd+6Bx7BFcNVZw4PAJqTR9KnT4WLyTCBmtNR7TkmHjiyvB2lXBnRx5A7xI3q
	 /0m2jfGJNeUb8vFWPNOJNBwj3VNitCGgGQbAUoNhn3SwVCbORKrewOMV66Hlf0VW+9
	 E6W1u7AkeulbH9ZnEW3t/XnF+/1d3a9GbGysmCfVhuhi5d69b+ApIekZxdN6XdMzqt
	 htWopMUw9o6v22qlI/KuuEcKw35FP/PTIaj2WUs+uzlFVGqqt44+x/TC2cM4ajHGfq
	 E2rNvQaNBgat7cfNSN65UaVbAMZlBOaClKb2ASGk2GpXPaw2tAZQF3YhzjiIkyt9l3
	 j7MHUzpqjUpzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CBD2552A11;
	Fri, 11 Dec 2026 20:18:22 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:18:23 +0100
Subject: [PATCH v3 2/2] ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume
 ring in the driver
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
Message-Id: <20261211-gsx1000-v3-2-9eb49797db58@gmail.com>
References: <20261211-gsx1000-v3-0-9eb49797db58@gmail.com>
In-Reply-To: <20261211-gsx1000-v3-0-9eb49797db58@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020301; l=7758;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=az9F0bwkGflEte7d15odXM1QIJ0XBV4Zsg0PS2ArN9U=;
 b=sAEoED5fY1IAptBBOS2pu1odCvkxtv5nJc/jwQ3jedZHBX+rQ2CtgS4mbtU6tC5E+deCYX5DR
 4nAH4CL8M+SCfpvP4nHZjyV8vg5fqGxUp/IBbEuxjh/hZ0ljk9DB88z
X-Developer-Key: i=aladex@gmail.com; a=ed25519;
 pk=BRFQEVGQ1X027TItMW+SIsAtbYscopzlk1EJT8Girkg=
X-Endpoint-Received: by B4 Relay for aladex@gmail.com/20261127 with
 auth_id=1663
X-Original-From: Andrei Aleksandrov <aladex@gmail.com>
Reply-To: aladex@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrei Aleksandrov <aladex@gmail.com>

The volume ring of the GSX 1000 v2 is an encoder that does not report
its direction. The device sends HID Vol+/Vol- (consumer usages 0xe9 and
0xea, report 2 on interface 5) until the volume the host writes to FU 12
matches the ring position, one event per detent. Windows answers every
event with a 2 % step on its volume scale; the device compares the
written value with 1/256 dB precision and stops asking once it matches.

On Linux these events reach the desktop as global KEY_VOLUMEUP and
KEY_VOLUMEDOWN, the desktop applies its own step size (5 % by default in
KDE), the result does not match the ring, and the device keeps
correcting: the volume oscillates or runs away. Existing workarounds
remap the keys to "reserved" in hwdb, which disables the ring.

Register an input handler that filters KEY_VOLUMEUP/KEY_VOLUMEDOWN only
from input devices whose parent is this USB device, so another keyboard
or another GSX is not affected. Each press steps the control added in the
previous patch by 2, as Windows does, and notifies user space; the
device then sees the expected value, and the ring and the display stay
in sync. The step runs in a work item because the filter is called in
atomic context and the USB write sleeps.

Tested with a GSX 1000 v2 (firmware 2.13) on PipeWire/KDE: slow and fast
turns in both directions, 0 -> 100 % by the ring, slider changes,
unplug/replug and suspend/resume (the desktop volume is restored on the
device).
usbmon shows one SET_CUR pair per detent and no reversals, as in the
Windows captures.

Link: https://github.com/Aladex/epos-gsx
Signed-off-by: Andrei Aleksandrov <aladex@gmail.com>
---
 sound/usb/mixer_quirks.c | 152 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 152 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index b340e443efda..cba79e3401ce 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -4704,10 +4704,17 @@ static const DECLARE_TLV_DB_RANGE(snd_gsx1000_vol_tlv,
 	74, 100, TLV_DB_SCALE_ITEM(-442, 17, 0),
 );
 
+#define SND_GSX1000_RING_STEP	2	/* one ring detent, as on Windows */
+
 struct snd_gsx1000_vol {
 	struct usb_mixer_elem_list list;	/* kctl private data */
 	struct mutex lock;			/* serializes value and USB writes */
 	unsigned int value;			/* 0..SND_GSX1000_VOL_STEPS */
+	struct work_struct ring_work;
+	atomic_t ring_delta;
+	struct input_handler ih;
+	struct input_device_id id_table[2];
+	bool ih_registered;
 };
 
 #define to_gsx1000_vol(l)	container_of(l, struct snd_gsx1000_vol, list)
@@ -4825,10 +4832,151 @@ static const struct snd_kcontrol_new snd_gsx1000_vol_control = {
 	.tlv = { .p = snd_gsx1000_vol_tlv },
 };
 
+/*
+ * The ring keeps sending Vol+/Vol- until the host volume matches the ring
+ * position, one detent per event.  Answer these requests here instead of
+ * passing them on as global volume keys, so the desktop does not apply its
+ * own step size to them and only this card is affected.
+ */
+static void snd_gsx1000_ring_work(struct work_struct *work)
+{
+	struct snd_gsx1000_vol *vol =
+		container_of(work, struct snd_gsx1000_vol, ring_work);
+	int delta = atomic_xchg(&vol->ring_delta, 0);
+	int value, changed;
+
+	if (!delta)
+		return;
+
+	CLASS(snd_usb_lock, pm)(vol->list.mixer->chip);
+	if (pm.err < 0)
+		return;
+
+	scoped_guard(mutex, &vol->lock) {
+		value = clamp_t(int, vol->value + delta * SND_GSX1000_RING_STEP,
+				0, SND_GSX1000_VOL_STEPS);
+		changed = __snd_gsx1000_vol_set(vol, value);
+	}
+	if (changed > 0)
+		snd_ctl_notify(vol->list.mixer->chip->card,
+			       SNDRV_CTL_EVENT_MASK_VALUE, &vol->list.kctl->id);
+}
+
+#if IS_REACHABLE(CONFIG_INPUT)
+static bool snd_gsx1000_ih_filter(struct input_handle *handle,
+				  unsigned int type, unsigned int code,
+				  int value)
+{
+	struct snd_gsx1000_vol *vol =
+		container_of(handle->handler, struct snd_gsx1000_vol, ih);
+
+	if (type != EV_KEY ||
+	    (code != KEY_VOLUMEUP && code != KEY_VOLUMEDOWN))
+		return false;
+
+	/* Act on presses only; swallow releases and repeats as well */
+	if (value == 1) {
+		atomic_add(code == KEY_VOLUMEUP ? 1 : -1, &vol->ring_delta);
+		schedule_work(&vol->ring_work);
+	}
+	return true;
+}
+
+static bool snd_gsx1000_ih_match(struct input_handler *handler,
+				 struct input_dev *dev)
+{
+	struct snd_gsx1000_vol *vol =
+		container_of(handler, struct snd_gsx1000_vol, ih);
+	struct usb_device *snd_dev = vol->list.mixer->chip->dev;
+	struct device *parent;
+
+	/* Only the HID interface of this very card, not an identical one */
+	for (parent = dev->dev.parent; parent; parent = parent->parent) {
+		if (parent == &snd_dev->dev)
+			return true;
+	}
+	return false;
+}
+
+static int snd_gsx1000_ih_connect(struct input_handler *handler,
+				  struct input_dev *dev,
+				  const struct input_device_id *id)
+{
+	struct input_handle *handle;
+	int err;
+
+	handle = kzalloc_obj(*handle);
+	if (!handle)
+		return -ENOMEM;
+
+	handle->dev = dev;
+	handle->handler = handler;
+	handle->name = handler->name;
+
+	err = input_register_handle(handle);
+	if (err)
+		goto err_free;
+
+	err = input_open_device(handle);
+	if (err)
+		goto err_unregister;
+
+	return 0;
+
+err_unregister:
+	input_unregister_handle(handle);
+err_free:
+	kfree(handle);
+	return err;
+}
+
+static void snd_gsx1000_ih_disconnect(struct input_handle *handle)
+{
+	input_close_device(handle);
+	input_unregister_handle(handle);
+	kfree(handle);
+}
+
+static void snd_gsx1000_ih_register(struct snd_gsx1000_vol *vol)
+{
+	struct usb_mixer_interface *mixer = vol->list.mixer;
+	struct input_device_id *id = &vol->id_table[0];
+	int err;
+
+	id->flags = INPUT_DEVICE_ID_MATCH_VENDOR | INPUT_DEVICE_ID_MATCH_PRODUCT |
+		    INPUT_DEVICE_ID_MATCH_EVBIT | INPUT_DEVICE_ID_MATCH_KEYBIT;
+	id->vendor = USB_ID_VENDOR(mixer->chip->usb_id);
+	id->product = USB_ID_PRODUCT(mixer->chip->usb_id);
+	id->evbit[BIT_WORD(EV_KEY)] = BIT_MASK(EV_KEY);
+	id->keybit[BIT_WORD(KEY_VOLUMEUP)] = BIT_MASK(KEY_VOLUMEUP);
+
+	vol->ih.filter = snd_gsx1000_ih_filter;
+	vol->ih.match = snd_gsx1000_ih_match;
+	vol->ih.connect = snd_gsx1000_ih_connect;
+	vol->ih.disconnect = snd_gsx1000_ih_disconnect;
+	vol->ih.name = "snd-usb-gsx1000-ring";
+	vol->ih.id_table = vol->id_table;
+
+	err = input_register_handler(&vol->ih);
+	if (err)
+		usb_audio_warn(mixer->chip,
+			       "GSX 1000: cannot register ring handler: %d\n", err);
+	else
+		vol->ih_registered = true;
+}
+#else
+static void snd_gsx1000_ih_register(struct snd_gsx1000_vol *vol) {}
+#endif /* IS_REACHABLE(CONFIG_INPUT) */
+
 static void snd_gsx1000_vol_free(struct snd_kcontrol *kctl)
 {
 	struct snd_gsx1000_vol *vol = to_gsx1000_vol(snd_kcontrol_chip(kctl));
 
+#if IS_REACHABLE(CONFIG_INPUT)
+	if (vol->ih_registered)
+		input_unregister_handler(&vol->ih);
+#endif
+	cancel_work_sync(&vol->ring_work);
 	mutex_destroy(&vol->lock);
 	kfree(vol);
 	kctl->private_data = NULL;
@@ -4852,6 +5000,8 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	vol->list.resume = snd_gsx1000_vol_resume;
 	vol->value = SND_GSX1000_VOL_DEFAULT;
 	mutex_init(&vol->lock);
+	INIT_WORK(&vol->ring_work, snd_gsx1000_ring_work);
+	atomic_set(&vol->ring_delta, 0);
 
 	kctl = snd_ctl_new1(&snd_gsx1000_vol_control, &vol->list);
 	if (!kctl) {
@@ -4871,6 +5021,8 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	if (err < 0)
 		usb_audio_warn(mixer->chip,
 			       "GSX 1000: cannot set initial volume: %d\n", err);
+
+	snd_gsx1000_ih_register(vol);
 	return 0;
 }
 

-- 
2.56.1


