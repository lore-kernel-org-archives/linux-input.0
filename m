Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797023579;
	b=j5Y5chyEfRn1IaXj1ewaGXo9qvvPtnDqYUF3d0LhDaDyPgBNrMG9BwHY5Gavrz5HEPta
	 uw4f9kV4UwTqf1dxEtZ4cb5CFUzcnHFy4hJVO20rZgsk0Ta6HdgWoJQxB0JrIX9/kQ+sc
	 cxZlyjpqFjL+mLjl3zi54e7H2wx9lnMN/aVoT0N3ueFK5YRrEHg9khT1UYbjK4aIJgFN7
	 ekW7DHKIEo/PsCsKc3g/LnbIKG474Xrafvc1H1637+i7VQ6EPnuRLStazBLL2z6NOwj3j
	 m16XVCMC0CgrVxpaYT5As6HMzJiLY27CQM0K4FmER6Cfx73DtsRsFi9iJVEWzUJJxTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023579;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ree6F0N/XrHGTnY0X8+XGrbKu6Z+6cmH23QaUs9JEVg=;
	b=w+g4U45E1wahpDsVSQVjErnHFgKztDlGHSBGkWA3dBDX44OvxTWCrV6be3h9WKG5UOZs
	 mxKX0l5b4u1z0zewjvcnszdqjkxVmgSHserBaXIf2w4QRxB6pKr0n4zQhA+WesrBKaoiJ
	 5l5gTCCv1+14CUPBF+W0hf5FtrU/+k/yNUmz6rnvvFnrJYsbJmtOR/WCkKDwZRr9bWyAk
	 Atc4Ys41E2hjyuXA21EwG0jYKlinUM0QwscQN02qE6JsT/80oYNcrVejJ3DZwTlIuM1lf
	 2blfKt59lAoaTZ4T+4zc5wEG2izACiq1NJ5uIBxR+Qlq6IQ8xkmkrzsX+0VrGZC0G1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAXcxvAL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7145E606A336;
	Fri, 11 Dec 2026 21:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAXcxvAL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797023579;
	b=Q/Y2uoTwzlbYYhOUg+7wSuoDqhDSg1iV+XkvUE6R25X3ELmZafANylQ6xszkpPCBXWfC
	 ClEWQ0KxliG/eJTt8N5Pb3fzlFh5+exSV+Uq4UnKF/lL4dh+CmLUj64NYu59ccIQLdLY9
	 aCjf5tKI43vBJcoio2cMTeJpnZrcBQxbTY3VPoxvWODFfW8JZRnSJ0Jkb3DGgJdUC40b/
	 wEJVWy/PXGQn3R0MxFsLM0ikpLo9e7dk5oDlF0GgX5JqVFtr8EZXYVMAB01SCs5qEipTb
	 hMhN5W6204+FdAbL957gMYlAQBhku6/9LzE5LzSBD7f6xwqNx9A1nPGLJU5+cyCDk5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797023579;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ree6F0N/XrHGTnY0X8+XGrbKu6Z+6cmH23QaUs9JEVg=;
	b=S5ITRiyYAH3GNxzj8+1KDoV0v0R+eOIW4hGYEMLlbgHp28zSaYfPR80rX9MPOF0f9xnm
	 Mesh/JngJb+LB5oJCyo6lQ17EfaLwcNAtEPA5OsWjQ7HN9guY+KeNKkekaw1Eg7AzKx9O
	 bMqo4jhfcQpHA6Wq5RnSnoWMr8au0soFbK1q+jIOkptxnuXm6y62GLxEkwUSgozHoQ09Q
	 85IurWDfc5zniyjZwazHaSjULlpKyunwg8YTOGF9BWdDmc6XhufGV1Mrem5J6MZ/OxjqL
	 jpKCgkOFJWSbwP9039zSE4SInvgpAFoLSCePm3oW6QDvA98GNJ6KEtrEHpq1p3GXV1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E601B1F01564;
	Fri, 11 Dec 2026 21:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023579;
	bh=ree6F0N/XrHGTnY0X8+XGrbKu6Z+6cmH23QaUs9JEVg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GAXcxvALLjfndNSdvPIHStYSAkQFQtLNdm8EBbcIeTyRMmbY5nmQAxbMjInhScVwE
	 5Z0XNINYDzbaKkCFuiUpD9QW63zkXPV+MD3wKQ6Owj5gnVRACStN4iHH+hpCm3/GbG
	 wECGf/YbPCGPltl5HZFRdN7du9KhzNCXvhMKJVMvRIZDtKdlbEcWOR8uhzD0qDZnC9
	 Q8CqrqfFNhbbl383qGuuAKg0rGbF4CoP02mhJRMYQL+1iwPjEgxLIK1MerUESnoEC5
	 U8fdwO7yjjYU+SVIK6//PDpsRsg62cufFAloMEbOdjar9Q7d+iArdBIJY5n/UL0t3n
	 9u1BrxgGDOeWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DE2E52AAB;
	Fri, 11 Dec 2026 21:12:57 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:12:58 +0100
Subject: [PATCH v5 2/2] ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume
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
Message-Id: <20261211-gsx1000-v5-2-761e5f981bfc@gmail.com>
References: <20261211-gsx1000-v5-0-761e5f981bfc@gmail.com>
In-Reply-To: <20261211-gsx1000-v5-0-761e5f981bfc@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797023576; l=9645;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=EXxrbK7tCdFqHM3lm6FhRWKwLj9HznziDwArpHPe1Gc=;
 b=dVEMGxNj4iqauJpKFtOTEK/SVv0m+w6AVsJHqQUU0JDxwv4amfkGEnUPcOVBX4b1gGEHx1jzY
 lM6+gbonGpzCV8rAxM4a0JA8zhmhqO9+uW7NddjRPa2skh0OchVV+dH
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
atomic context and the USB write sleeps. The work runs on the freezable
workqueue, so it does not race with system suspend and resume, and keeps
the device awake with a runtime PM reference on the control interface
rather than through chip->active, which probe and resume raise without
taking one. On disconnect the handler is unregistered right away, even
if user space keeps the card open.

Tested with a GSX 1000 v2 (firmware 2.13) on PipeWire/KDE: slow and fast
turns in both directions, 0 -> 100 % by the ring, slider changes,
unplug/replug and suspend/resume (the desktop volume is restored on the
device).
usbmon shows one SET_CUR pair per detent and no reversals, as in the
Windows captures.

Link: https://github.com/Aladex/epos-gsx
Signed-off-by: Andrei Aleksandrov <aladex@gmail.com>
---
 sound/usb/mixer_quirks.c | 192 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 192 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 1fe3ef8ee2a2..acfeca586187 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -4704,11 +4704,18 @@ static const DECLARE_TLV_DB_RANGE(snd_gsx1000_vol_tlv,
 	74, 100, TLV_DB_SCALE_ITEM(-442, 17, 0),
 );
 
+#define SND_GSX1000_RING_STEP	2	/* one ring detent, as on Windows */
+
 struct snd_gsx1000_vol {
 	struct usb_mixer_elem_list list;	/* kctl private data */
 	struct mutex lock;			/* serializes value and USB writes */
 	unsigned int value;			/* 0..SND_GSX1000_VOL_STEPS */
 	bool synced;				/* the device holds value */
+	struct work_struct ring_work;
+	atomic_t ring_delta;
+	struct input_handler ih;
+	struct input_device_id id_table[2];
+	bool ih_registered;
 };
 
 #define to_gsx1000_vol(l)	container_of(l, struct snd_gsx1000_vol, list)
@@ -4828,10 +4835,189 @@ static const struct snd_kcontrol_new snd_gsx1000_vol_control = {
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
+	struct snd_usb_audio *chip = vol->list.mixer->chip;
+	int delta = atomic_xchg(&vol->ring_delta, 0);
+	struct usb_interface *intf;
+	int value, changed, err;
+
+	if (!delta || atomic_read(&chip->shutdown))
+		return;
+
+	/*
+	 * Keep the device awake through its own control interface instead of
+	 * snd_usb_lock: this work is not synchronized with probe and resume,
+	 * which raise chip->active without taking runtime PM references, so
+	 * snd_usb_autoresume() could pair with a put it never got.  Removal
+	 * cancels the work before the mixer goes away.
+	 */
+	intf = usb_ifnum_to_if(chip->dev, SND_GSX1000_CTRL_IFNUM);
+	if (!intf)
+		return;
+	err = usb_autopm_get_interface(intf);
+	if (err < 0)
+		return;
+
+	scoped_guard(mutex, &vol->lock) {
+		value = clamp_t(int, vol->value + delta * SND_GSX1000_RING_STEP,
+				0, SND_GSX1000_VOL_STEPS);
+		changed = __snd_gsx1000_vol_set(vol, value);
+	}
+	usb_autopm_put_interface(intf);
+
+	if (changed > 0)
+		snd_ctl_notify(chip->card, SNDRV_CTL_EVENT_MASK_VALUE,
+			       &vol->list.kctl->id);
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
+		/* Freezable, so it does not run across system suspend/resume */
+		queue_work(system_freezable_wq, &vol->ring_work);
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
+/* Stop handling the ring; safe to call more than once */
+static void snd_gsx1000_ring_stop(struct snd_gsx1000_vol *vol)
+{
+#if IS_REACHABLE(CONFIG_INPUT)
+	if (vol->ih_registered) {
+		input_unregister_handler(&vol->ih);
+		vol->ih_registered = false;
+	}
+#endif
+	cancel_work_sync(&vol->ring_work);
+}
+
+/*
+ * Called on disconnect.  The control, and vol with it, may live on while
+ * user space keeps the card open; stop swallowing the ring keys now.
+ */
+static void snd_gsx1000_mixer_disconnect(struct usb_mixer_interface *mixer)
+{
+	snd_gsx1000_ring_stop(mixer->private_data);
+}
+
 static void snd_gsx1000_vol_free(struct snd_kcontrol *kctl)
 {
 	struct snd_gsx1000_vol *vol = to_gsx1000_vol(snd_kcontrol_chip(kctl));
+	struct usb_mixer_interface *mixer = vol->list.mixer;
 
+	/* The mixer outlives the control; do not let it call back into vol */
+	if (mixer->private_data == vol) {
+		mixer->private_free = NULL;
+		mixer->private_data = NULL;
+	}
+	snd_gsx1000_ring_stop(vol);
 	mutex_destroy(&vol->lock);
 	kfree(vol);
 	kctl->private_data = NULL;
@@ -4855,6 +5041,8 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	vol->list.resume = snd_gsx1000_vol_resume;
 	vol->value = SND_GSX1000_VOL_DEFAULT;
 	mutex_init(&vol->lock);
+	INIT_WORK(&vol->ring_work, snd_gsx1000_ring_work);
+	atomic_set(&vol->ring_delta, 0);
 
 	kctl = snd_ctl_new1(&snd_gsx1000_vol_control, &vol->list);
 	if (!kctl) {
@@ -4874,6 +5062,10 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	if (err < 0)
 		usb_audio_warn(mixer->chip,
 			       "GSX 1000: cannot set initial volume: %d\n", err);
+
+	mixer->private_data = vol;
+	mixer->private_free = snd_gsx1000_mixer_disconnect;
+	snd_gsx1000_ih_register(vol);
 	return 0;
 }
 

-- 
2.56.1


