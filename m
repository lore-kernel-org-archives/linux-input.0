Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070333;
	b=xE7Y7QakA2mQK8vqSEOUxvLxKI/kqkhAlKrl8Jcv9ZT4BoY9ObG++tGYkr/se5DUTkvN
	 s1v28gDquDM65/VGtTXLUBkWxTA7PN7xlXQodf7stSoVs+Zf9cRi1ODD9wjn61inHfvg3
	 oAm+hcRte4CXRcX9zu3zpNgkpAMWIdROi5BeO9lIiJmC0Dl5I0uf3cPm/FE6C1zNWhVMY
	 U1vWi6eCAaouNBNmfbTM/Wc3SqGkFoNMubO/d9YGi5b+ocBKh+cWXo1mMY0Va9Ybe1nFs
	 ZNTk5Mndwdk27WExJoxYw8NAIfasKk9Xx9mlQrqtSe8UnJ36w7g1ljqWY7/30BPhdUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070333;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SBVE2etjAqMMUd+SmVHgMVb4nbgZvHoBJ4mk1NYvy5M=;
	b=SqgTkaFfYmblQQV+bwaxeuDq5Fhl9mVspKvlWO0uNpKZ0/OXWcp2EBqf8RfyQcWy3cWk
	 SWqt6sRaQpa7PgB9T986UAih/1UJFnJABpRFqLPugypgVnGUdzczz7LV97oiwkR7fvZta
	 h1YAxr1SmTH7A5n+aYjl4ATvCgi8Cq+F8di246iXfqxhf830KHN622qiCSM4gxYILUpkt
	 4wdzMLiuYe6RKAsluk0BHltxiD5vDQm1jNiKESuNN6HJxysNIbZ9e1aPqnGI6HhXeCHaL
	 T8Rz1NjIhGvHVQ40fVUBpEGNowGyrod5a343yUaMVWSS92qZNZav0ysGi0GsoWhSalw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqQ2aNLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973B3606A692;
	Sat, 12 Dec 2026 10:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqQ2aNLb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797070333;
	b=CO/66U97/VMJxUmbm8I8yizIQ+J8yk4hqCl4PD4+07aPiAXLabnnH9yfhNQ1rnyN0c42
	 tmMLoW7UeRTgw2YKO3cHoWjS7K63olX2A+IFdtJ8lPr11iAUvEd2AbMPjb0rcj98xYiQg
	 qZCZwUhMsr0kbKL7DyFOaiXWD43eDogPovWq7X1voXWv+NYlnWSoQJMqHXP2+Fw4ebn/P
	 NTnPTUHfyyfgGHgy51b2lgv5WuTHM+Mmps/5KmXDYoWefbxDqo0C3DseqedOjb14HlGvi
	 Vs5ZhMCyi8befhIEqXsczSc/5iBsE1SqvamBGkihzSm4QW+43A5gV+8DAdMV5p9a5SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797070333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SBVE2etjAqMMUd+SmVHgMVb4nbgZvHoBJ4mk1NYvy5M=;
	b=J/TTCEih/XK4NVmAb4TajVkAUNMU/VeC9XtE7HtewEYLpac6vCWrma/fD9R4g5433H19
	 iiA4y2b61wifrT2RabZpkRg/ewL2fzOqomILsB9mZaQqg+i6JEJ71ssIddOpHFM6RsdJn
	 sYeJ72otWRraNY0DkTkauBr4ZCn+nYzNueMAL7h6vTu4TDGCEONS0/4NqVO2IkqbA3T03
	 D7LkZj5CF2C5VGHBS6DfPy5cpE9q21qo0h15zKkxzUoHUgQVttx8Vnnrrs2HhVhsunA3K
	 npB9ECbtqb5BG2L6Bp5a97ZTKGJBRtM8pe0uO8QUEpmQe59S6iWN1+4g4NV/6GyruDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 977D91F01566;
	Sat, 12 Dec 2026 10:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070333;
	bh=SBVE2etjAqMMUd+SmVHgMVb4nbgZvHoBJ4mk1NYvy5M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eqQ2aNLb5zJjb9d7zihm77SaxKwxnXgJ8Lrssi0QstJvc67jFjK3fQlKShzaSVZxU
	 aeZU1k9jipmHYAaoVU9QAPkHtscHhLzWEdkvuCBNlrkU+5vnOmg6Xz6KDt0ef8qufm
	 RFTQC1ztOHicpnfLbtxw9cYRwToliC78Rck0o4JZIW3ct/n/1kr1zmdWGq1xhr24X7
	 UG50lVALg+HgSrZUJDMjqKc6YDRxRb6fmRIK/xA6lY1R/e40QCNt7CHm0YkQiUBxns
	 uq+s5VSJ7SPS2M7Df1zfQgPvIE5MBLYqXqJ+Hf1dQmlRh5vBchRD8c7IeKa5NIl+x2
	 cq9uBDwM59tvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1319052DD3;
	Sat, 12 Dec 2026 10:12:11 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:12:10 +0100
Subject: [PATCH v6 1/3] ALSA: usb-audio: Make the DualSense input handle
 helpers generic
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
Message-Id: <20261212-gsx1000-v6-1-70a833d73e24@gmail.com>
References: <20261212-gsx1000-v6-0-70a833d73e24@gmail.com>
In-Reply-To: <20261212-gsx1000-v6-0-70a833d73e24@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070329; l=1967;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=dGUFCksRaFJQpm6sSxnPokRZvTDWeboDjbvZUAy1QUQ=;
 b=+eR6AMsnYoldUAfWaE1uSHZguf+7QvVhOup9wqm3082Vvq0C8tqiQR4U+b9ddP3EanmTFMgN4
 EYg7JwOQi7xAH2TjF0WpEjexZFOmMp1ASre3OaEo9G4MQLAjgyUSBM/
X-Developer-Key: i=aladex@gmail.com; a=ed25519;
 pk=BRFQEVGQ1X027TItMW+SIsAtbYscopzlk1EJT8Girkg=
X-Endpoint-Received: by B4 Relay for aladex@gmail.com/20261127 with
 auth_id=1663
X-Original-From: Andrei Aleksandrov <aladex@gmail.com>
Reply-To: aladex@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrei Aleksandrov <aladex@gmail.com>

snd_dualsense_ih_connect() and snd_dualsense_ih_disconnect() only open
and close an input handle and have nothing specific to the DualSense.
Rename them to snd_usb_ih_connect() and snd_usb_ih_disconnect(), so the
next quirk that listens to an input device can use them instead of a
copy.

No functional change.

Signed-off-by: Andrei Aleksandrov <aladex@gmail.com>
---
 sound/usb/mixer_quirks.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 4c7d68311f20..cfd6549c1a65 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -605,9 +605,10 @@ static bool snd_dualsense_ih_match(struct input_handler *handler,
 	return false;
 }
 
-static int snd_dualsense_ih_connect(struct input_handler *handler,
-				    struct input_dev *dev,
-				    const struct input_device_id *id)
+/* Generic input handle connect/disconnect for mixer quirks */
+static int snd_usb_ih_connect(struct input_handler *handler,
+			      struct input_dev *dev,
+			      const struct input_device_id *id)
 {
 	struct input_handle *handle;
 	int err;
@@ -637,7 +638,7 @@ static int snd_dualsense_ih_connect(struct input_handler *handler,
 	return err;
 }
 
-static void snd_dualsense_ih_disconnect(struct input_handle *handle)
+static void snd_usb_ih_disconnect(struct input_handle *handle)
 {
 	input_close_device(handle);
 	input_unregister_handle(handle);
@@ -749,8 +750,8 @@ static int snd_dualsense_jack_create(struct usb_mixer_interface *mixer,
 
 	mei->ih.event = snd_dualsense_ih_event;
 	mei->ih.match = snd_dualsense_ih_match;
-	mei->ih.connect = snd_dualsense_ih_connect;
-	mei->ih.disconnect = snd_dualsense_ih_disconnect;
+	mei->ih.connect = snd_usb_ih_connect;
+	mei->ih.disconnect = snd_usb_ih_disconnect;
 	mei->ih.start = snd_dualsense_ih_start;
 	mei->ih.name = name;
 	mei->ih.id_table = mei->id_table;

-- 
2.56.1


