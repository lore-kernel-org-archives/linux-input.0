Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.3.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807232;
	b=dUJ/C+6YFkmhEwm3d7zr09GnP5ySkRWQJ8c4tZNTmTfSFoibiwdwXU0C3CqE4XQ6S0v0
	 6kH20VYVqHddpAWrys4OenZZ3ZQUlKAbIY0kxJxIprglrdxXu6KiHlGlXjDEF7kU8obXV
	 n5XN+KmRMz3o1FXNeoI6G1HzKs4ZseElkYGX+9BRfFP64bxZHwTWIjQ1s20YyBS+Lkl0r
	 yFszNlZisT6SPLpTr3wh5sKZvL6QRu/6z5DUds2uIR3ckQ2IW2rbUrM4hQVEv4Qc8aWM7
	 H/8Xs3te049pkqFKeZV+YsyiMFMgwIp2tQzi4x8qcQ1NTN9rnYCFBGchqobvu2c7v4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807232;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=MtkKNrlMHOkoOEBqSFILqBM/Pfkc20sb51o1mhR08W8=;
	b=a/pL/I+Ya8bSOp83MLXUMYOymhqRI/Dup/SBd0pYd426k2qdIO4CXnaNFLDQFEt75RTA
	 U41MlpoXkFFH5mK4Fam6RUMBcAoWRHahDl6G6TBGIQfOpguTwG8HCYPmltuDuYnN6OSyn
	 6+u0Gi8A3+JTrWP/eNaIk8WOCeSSnFbWOwj2OeqjXO7nNd65GnzDVsmXMoE0GC0CHOA9y
	 920KKopha6yMD0fTyAPbFM7QhvHqEEKsZaWINN+UL7xXLH2Pri2XnVICp4mEiOa2Nx6Rz
	 z3cGQG9XNyOZTAaDJa5RYtW7TpQ0EqvRb4MqpgsTUklJlrGMWhz26Wq2LUKbCPJsEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=plamper.org;
	spf=pass smtp.mailfrom=rsend.plamper.org;
	dkim=pass header.d=plamper.org header.i=@plamper.org header.a=rsa-sha256 header.s=resend header.b=m9d7sKH6;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=AaINRAeb;
	arc=none smtp.remote-ip=54.240.3.9
Received: from a3-9.smtp-out.eu-west-1.amazonses.com (a3-9.smtp-out.eu-west-1.amazonses.com [54.240.3.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE4E606A32F;
	Wed,  9 Dec 2026 09:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE4E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=plamper.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.plamper.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=plamper.org header.i=@plamper.org header.a=rsa-sha256 header.s=resend header.b=m9d7sKH6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=AaINRAeb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=plamper.org; t=1796807230;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=ttVbDXAESrUkfdJjfVlf6QFvSf4Y7VNXYlihlhyS+cE=;
	b=m9d7sKH6j3+ukY3URAgB2w90FlNEoGulZjAPzA8u5qawwTNk2k78yDNp07nKO9UJ
	oV5yOoa2bSHgqM1njc33zN6QJiIC5r65ZFXUcBbFwGEelSH3R8qKf09jnhXvmdlpxOn
	nIhMA3Fu30I4UXNh6nFQU4FzA9W9xg9NHvgm3lwY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796807230;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=ttVbDXAESrUkfdJjfVlf6QFvSf4Y7VNXYlihlhyS+cE=;
	b=AaINRAebyWt0UhxuX43Mt2VxNybUPLlqP1V60FbqVcWWLXRBwDlcIaJCYquDQLQi
	Rq6LcYCZw1bFSKhsTScWuEolX7k6WCCCbsYemPwNMzLu7fnyhN2RTD7QAn8WCce5l5q
	r8XIaiAa0uEnRVahtw1uREqgIgYreS13i/evBqN8=
In-Reply-To: <80698ae4-fc25-4813-9bd7-ad423a2ddcf8@leemhuis.info>
References: <80698ae4-fc25-4813-9bd7-ad423a2ddcf8@leemhuis.info>
From: Felix Plamper <felix@plamper.org>
To: linux-input@vger.kernel.org
Cc: regressions@leemhuis.info, jikos@kernel.org, bentiss@kernel.org, 
	edouglas7358@gmail.com, hadess@hadess.net, 
	regressions@lists.linux.dev, bluearch@t-online.de, 
	erikhakan@gmail.com, stable@vger.kernel.org
Subject: [PATCH] HID: logitech-hidpp: map Signature M650 side buttons to
 BTN_SIDE/BTN_EXTRA
Message-ID: <010201a25a0e840e-04673503-7183-48df-b9dd-cdef0c557843-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 09:07:10 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.Sw8hhkdcFV1Jv48eoSd9T/PdcdaaGD2FHsmn8ZbG7K5i5ZGicKkVGZpxTgmAo0b8qBT5TIaKIDvLFxUT2JYBzX2mmPYCVr21Q6WrIYM2Ls1QxuEEPO/T918BlhElb5KDJ2Tzrvxrl6s8Q99Dy2uZtmx+6ucyEPUxJX6R7n2EHDU=:1.eu-west-1.mn4CV6NdxyxonKM+/Hjvd874GJxbRQyaS3Zo0NapPlc=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.3.9

Diverting the Signature M650 side buttons via HID++ 2.0 mapped controls
0x0053 and 0x0056 to BTN_BACK and BTN_FORWARD instead of BTN_SIDE and
BTN_EXTRA, breaking standard Back/Forward navigation in Wayland
compositors, GTK, and browsers.

Map them to BTN_SIDE and BTN_EXTRA to =
match standard mouse button
behavior and USB dongle behavior while =
preserving press/release timing.

Fixes: 81a2f7801c11 ("HID: =
logitech-hidpp: enable reprogrammable buttons on Signature M650")
Reported-by: Felix Plamper <felix@plamper.org>
Closes: https://lore.kernel.=
org/r/74ce70a8-8faf-4bf0-8967-e5b4a4418ced@plamper.com
Cc: stable@vger.kernel.org
Signed-off-by: Felix Plamper <felix@plamper.org>
---
Hi Thorsten,

This is over Bluetooth (0005:046D:B02A), not a Bolt =
receiver -- over
the USB receiver the side buttons already emit =
BTN_SIDE/BTN_EXTRA and
work as expected. Since Erik's series targets =
Bolt-connected devices,
this Bluetooth-specific mapping in =
hid-logitech-hidpp is still needed.

Best regards,
Felix

 drivers/hid/hid-logitech-hidpp.c | 4 ++--
 1 file changed, 2 insertions(+)=
, 2 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c =
b/drivers/hid/hid-logitech-hidpp.c
index 60fc6b86a0..b2d756afb0 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp=
.c
@@ -3642,8 +3642,8 @@ struct hidpp_reprog_control_mapping {
 };
=20
 static const struct hidpp_reprog_control_mapping m650_reprog_control_mappi=
ngs[] =3D {
-	{ HIDPP_REPROG_CONTROL_BACK, BTN_BACK },
-	{ HIDPP_REPROG_CONTROL_FORWARD, BTN_FORWARD },
+	{ =
HIDPP_REPROG_CONTROL_BACK, BTN_SIDE },
+	{ HIDPP_REPROG_CONTROL_FORWARD, =
BTN_EXTRA },
 	{ }
 };
=20
--=20
2.56.1

