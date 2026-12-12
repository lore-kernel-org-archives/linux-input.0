Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070335;
	b=fEGniDj7TS8wHb8BbmXkBQUPtqSXY4dYFvooRU+jCPqpfUhQqXoHBwaJoP+D3zJNfTga
	 WKRQaq/BaMy4bYA5PuLn18ajW58jFBQvGW75J6fj+iUROiNEMHGZTaMskL7LlmuLUAKZv
	 O8ssVSAa0vEMBzKNWUfevD05pBlXKUKVglCgnK36ioqhN59o0Qq8+Z9ZkJd1t43+DYSJC
	 E9RV4LDJwPjl7MgUUD+WyoiBnDBRYajjFlY1nH44p7l07/uoOu0/DbTQxQ7q+A8zZVMup
	 /1DUKssKaEi4dCANKPzEcgfBm1tS2U6MiQqRkG95Mh/Dqsr1XwAVrUgyKZzLGVdHOnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070335;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mcF5RvxHMqTXD/4rlS9ua5z68vS6P9cRMCrznKUawEY=;
	b=05kDbcxqDU05GuBj0G25q0e/9X1rhK+49F1FVUYHU2UwDMtNSiNNtCWDNpUfKszX/KXH
	 3TyRD7VzGQIY743GYUOoJPyk/eJZN10EhFcrC/QFAgjnYmRvktKR6NIfp80QXU4Ee6XFU
	 QT0x/cGtf4AAFWgn9KZQwggROabSMlBIQ4g1Jax3GE0eIzggfv44mOtI5LMPgimbuPc4h
	 NsvCCoFQQCfJj8spO8o51MbA8Ig+czKAAlwenQeKE2pc/APIxCAPMYjLgcRnr5i1HWKsA
	 IhAO5Pmz968yth+DW/El42kFG589Q9SJZz2dyvxd2X5AEnV46mgS/dCnDzJyTgdfwAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbucfPoQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B81606A6AA;
	Sat, 12 Dec 2026 10:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbucfPoQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797070334;
	b=xBkv1bK6R4nH4WP+2LcL5OOk5ZCodk/uQWDO/MoxFq5rJyOPbtlIFJHJolOKW7dQqQHY
	 GquLQvN8iKdrSD/Fk00cxUkd91pYcDYqNdNPpLLwep/yX8QWjXeFTeUBRzg3mmeiGmDgQ
	 2Cx4fnOISE6br4SO27Lj7TToD5j2PFPMXwDWV/32iEoaucbHIsF3ueOw/JWoV/sSEZG40
	 scQoHhjCe4PVbBpGi2e0RxN6utJ7yEed1NnN84N7RP147EjQEGFEI4dm0qbXcfiIkWMlc
	 XyOxLK/rvvaqiGjydyeA3ZJVSK5/1ZWrA8Khqn5jDzZpWKp+8qb18vv7ZyqZcK8O7zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797070334;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mcF5RvxHMqTXD/4rlS9ua5z68vS6P9cRMCrznKUawEY=;
	b=RG+bcwrIvWfy5YHz3NfSSNM0fPPXmTF0w0b/zawa55f65q5BmgRuV60QlihCI3XWL7oN
	 N2nUjNOA69I7VHEgsjIv6janDeDuSIBDT6p6rfmOD37u4j7+npSb8rg4K+US3MEYmVr7M
	 BlHFKZngrqSFAMI6i5JEg5L1hO0HJOy9ogC3uOzvsBk6CpgLRSpq8aTMIaq4YHpP9Idlf
	 QGW2G65UlXpSmMLI6cEYAWljXipTlavjHLofkgl4WdVa7x+kfkuF14LELnKFSzGvurt6M
	 J0mx5S5b1LTrs+xZ6Rj5F7Jpvkoz7c4V/P36+xVT86t+NiwdGoxqg3NSzs5s942KwkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10D271F0156C;
	Sat, 12 Dec 2026 10:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070334;
	bh=mcF5RvxHMqTXD/4rlS9ua5z68vS6P9cRMCrznKUawEY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QbucfPoQnk0TQLnf4luamsuIrZUhxeIBeopSbaf6L+A6JJqt6d6/YIQZKuxN41ZO9
	 X6vVe3TByq5k29tIgxR7WtScPbR1zVP6rEBcvcobK9Y3Krk+gRv453RhMjzHC6dwBb
	 bCFJ2LysR+dzXfS4xNgpGBuYnV+vzFToFiBOXgQcEkN+z5eUDQZI+L4NrBQxkCtzKi
	 7b7v23VW+lTwXNC2xBhoBnRLH3llrHf11Cy+U8DNVvr1nJe4YSr//Qgs8si+dDgF0I
	 4PmD3Dx8lPk1sJa5VMmCaxFsrchKRFbFGEqwG3G+QtAIFNf2pazrAC8G/XIcqf72AN
	 X3MY5n+JNCPJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7250552DE4;
	Sat, 12 Dec 2026 10:12:11 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:12:12 +0100
Subject: [PATCH v6 3/3] ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume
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
Message-Id: <20261212-gsx1000-v6-3-70a833d73e24@gmail.com>
References: <20261212-gsx1000-v6-0-70a833d73e24@gmail.com>
In-Reply-To: <20261212-gsx1000-v6-0-70a833d73e24@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070329; l=8848;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=tyam/m6lCL4NhZOZEmqwuTShx6QRUJtntoB61eEXPig=;
 b=UXclZuBA7KEX9u2NutG53lVAik+aXfIS5A0x9z/8f0N6zhLNQaizt507Ecin56OGXZ2Amv4jW
 uPyakhNz2+4APRgSo3gS7ssOPF39EtL6+LaDM/F/tB+Cq/A1N84aMlK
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
 sound/usb/mixer_quirks.c | 153 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 153 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 538e4e2267d5..ac608e3f6aaa 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -4705,11 +4705,18 @@ static const DECLARE_TLV_DB_RANGE(snd_gsx1000_vol_tlv,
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
@@ -4829,10 +4836,150 @@ static const struct snd_kcontrol_new snd_gsx1000_vol_control = {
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
+	vol->ih.connect = snd_usb_ih_connect;
+	vol->ih.disconnect = snd_usb_ih_disconnect;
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
@@ -4856,6 +5003,8 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	vol->list.resume = snd_gsx1000_vol_resume;
 	vol->value = SND_GSX1000_VOL_DEFAULT;
 	mutex_init(&vol->lock);
+	INIT_WORK(&vol->ring_work, snd_gsx1000_ring_work);
+	atomic_set(&vol->ring_delta, 0);
 
 	kctl = snd_ctl_new1(&snd_gsx1000_vol_control, &vol->list);
 	if (!kctl) {
@@ -4875,6 +5024,10 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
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


