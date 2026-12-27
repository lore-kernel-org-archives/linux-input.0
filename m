Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798388988;
	b=hWw22RL69z3oYIH+Oj10L7o/siuLNGJofN+KEW070SbqbobzEjMwhRiJHr+sP2Qv0/VE
	 EMr9kbic3+zO4QoGhGib+/QlCHc4Bzzqs3vmq+9e2WmmyX8dK3YiMtTAAdmdQyRpV3l3x
	 Da4CvhK3cOc0jlgAceHHR704Zn4qKOoWBinJjddOYcXuE1eNJyHL8SgPJ39sLj3hfZza5
	 E1/th1ZkthwZkMAKZzqrEHNJjUEfpqzPw2Jt814MHDeRBNrRMiWFhbazsV89HuQuUJy7p
	 q1BjgWhFumKYFctrwHX2TF3RNoqbwiqYyStIHR1GkzNgAca4WLaPzaIXDJKMjCVvshg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388988;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKcCvXVdf3rWAXeYTlscoRVaRZOzZtamCQWwWt+Ktig=;
	b=cCIbmjXc8tH9FMAOdNYbh9mbOP73YlfNONP/5U31GZNRDFF+qCp0WmxY4HlQzau/3XXH
	 zPSvHcsucoFMg6ak4RtENuHZ5nuP1OlgASwfvmWy/hUMburZvPkljYMfXs9u2WViJj/aV
	 j7UdxX41411k75hN4zemxdiAA/Rp979AM4XO9m/aXqF/wFqfFDVkNW+voQx3BYrAjy9P0
	 j21m5+kLf5PpYoxBwjioY1WhQSwVaBzUXpvHMGJsCnFlvOwO7FrsdoHNrV6B5dhfP56tb
	 eI/wKz4onaf4Cz9isrs3lmK1Od5RuJDPlB91zJHT+bGib04Mze9Dz8jtSkWe5R7zo4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bGbGyj6/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D614C606A323;
	Sun, 27 Dec 2026 16:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGbGyj6/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388988;
	b=ce8LLjtzPLPd25ylHfCXwH/PDlmR+I8Vrpv8Mm29AR4HATvHO5pGCHNP5kSOjAcWgfVQ
	 7nZChybkvJW9satkhdZGTBBCcAWHNC9nhr33XDjwmOH2evqrSB7bT2P+KBoV2zUmudM3D
	 XyXsUmEGJ2zUr6DcJpx+t8yECCGRQez/CwxxNmCj0XGfe2yqVfkT2dp6TRSP3Xp7O3bfM
	 VQDPRl7vpZJfM+MKP88Kgp/3lLGe5dcMcXv8/hHJKAytrGDDUoCB6GwYTF6JEse4YgmE1
	 0fdPvumbF15vymspoYdllaWs+oNgzuQKwhk8IBFfzmVuuicyXkFGdnLLTqYFgbjxRkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388988;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKcCvXVdf3rWAXeYTlscoRVaRZOzZtamCQWwWt+Ktig=;
	b=SU8NW064dJHXF6e0bIlIk9U7v2pxf+EkjQ2IlqNbA9hoBhORI0rOZ93H6HzC1cp3BOGH
	 72qiHtKz1ZkxbbEqhVrVlAM93mRLvwalySmWo75PM+wpVuvmaDD3XhRPp2OEZtjHSKuG5
	 VzGg1hbZzAhTvTjgQatzKxBNTORUZ5cBAdXa/W+yEb2DX0IxRFSw5EKVbsVi14IRG3E7H
	 CFeGBsRxwxDMqUD8Gr6akktbetnSh2feZIDdNk7Nt/FPjQgPnmi4Th90TYyJToFpXMVZ3
	 UmykBWAsDCm7fUQHk8FJexy2OSW4GmL83ACxborgJoX5XsmdethSRfXRplGGUBt9xqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD9B91F000DB;
	Sun, 27 Dec 2026 16:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388988;
	bh=xKcCvXVdf3rWAXeYTlscoRVaRZOzZtamCQWwWt+Ktig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bGbGyj6/ajVwlfdDfH3pwr9XJdLgkSm+eGqUtpQhjB9hwXAopXh3QrGlYRNX8Z2MN
	 IybTKMfR/wYg6o7z5ankYmwbsbmjc+Kc36Y4FhjCWTb+wTGrsG8rRtdc0fFHzuys7M
	 uxVL97/6yXcP7iXdjIlSwmbBhoHsXFo+hE+VALw5ogJaUQTgNpn69FRPhwzogUPzw3
	 ZMCdZxTu1WSmzk+F7+HV8SZJiajTANWzaVcumDEjRvwLvVLspzXf9Yp7hamxSv/0yV
	 gyjws0k8x9pn3CW1obDmwg5huamK3/8QzUbhg2kgCiUmhZe9QdZHHf5v3xc6f7CHdt
	 GM7MF9FUY7/Gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D0E758152;
	Sun, 27 Dec 2026 16:29:47 +0000 (UTC)
From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan_via_B4_Relay?= <devnull+ilkecan.protonmail.com@kernel.org>
Date: Sun, 27 Dec 2026 19:28:36 +0300
Subject: [PATCH 1/2] HID: input: ignore D-pad usages in System Control
 collections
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
Message-Id: <20261227-hid-system-control-dpad-v1-1-018ad89630cc@protonmail.com>
References: <20261227-hid-system-control-dpad-v1-0-018ad89630cc@protonmail.com>
In-Reply-To: <20261227-hid-system-control-dpad-v1-0-018ad89630cc@protonmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Aseda Aboagye <aaboagye@chromium.org>, Carlos Llamas <cmllamas@google.com>, 
 Terry Tritton <terry.tritton@linaro.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1734;
 i=ilkecan@protonmail.com; h=from:subject:message-id;
 bh=6XMotewleFfcqTXc0yG0D1CQ/80tboQHPi6LQAJOwZk=;
 b=owJ4nJvAy8zAJdZ1b9rU1REyxxhPqyUxZBva/GzluedhXSAbzSA66Ulk4vej3qmPHp9a/bRhr
 R/bnz/rkwM7SlkYxLgYZMUUWRZmVBfIGM6e2Ss/nRVmDisTyBAGLk4BmEhbFyPD4Ws5hUHq3yYe
 UTtudXbXwtNVpfNFWSXq3O99tV/JIhG4n5Hhepep9vnvM8tdLyU4h6y91h7HIrZCpn2SbqpgoFR
 5ZB0PAIxlSEM=
X-Developer-Key: i=ilkecan@protonmail.com; a=openpgp;
 fpr=76CC66062AEBDD5C34CB1797FA2693580F3C44C5
X-Endpoint-Received: by B4 Relay for ilkecan@protonmail.com/default with
 auth_id=2008
X-Original-From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
Reply-To: ilkecan@protonmail.com
Content-Transfer-Encoding: 8bit

From: İlkecan Bozdoğan <ilkecan@protonmail.com>

Some keyboards declare a range of System Control usages that includes
the D-pad. hid-input maps those usages to ABS_HAT0X and ABS_HAT0Y, which
makes udev tag the keyboard as a joystick. Games then see a controller
that does not exist. For example, one game behaves as if the analog
stick were held up [1].

QMK keyboard firmware declared such a range by default until August
2026 [2], so many keyboards are affected.

Commit 1989dada7ce0 ("HID: input: ignore System Control application
usages if not System Controls") solved this kind of problem. It stopped
working for the D-pad when commit 80818fdc068e ("HID: fix generic
desktop D-Pad controls") moved the D-pad mapping ahead of the check.

Ignore the D-pad in System Control collections again. The mapping does
not change for "Do Not Disturb" or for the D-pad in other collections.

Fixes: 80818fdc068e ("HID: fix generic desktop D-Pad controls")
Cc: stable@vger.kernel.org
Link: https://github.com/libsdl-org/SDL/issues/16372 [1]
Link: https://github.com/qmk/qmk_firmware/pull/26295 [2]
Signed-off-by: İlkecan Bozdoğan <ilkecan@protonmail.com>
---
 drivers/hid/hid-input.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index a4d3536c7af2..27661307e622 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -880,6 +880,9 @@ static void hidinput_configure_usage(struct hid_input *hidinput, struct hid_fiel
 			}
 
 			if (usage->hid <= HID_GD_LEFT) {
+				/* Not a real D-pad, see "lazy vendors" below */
+				if (field->application == HID_GD_SYSTEM_CONTROL)
+					goto ignore;
 				if (field->dpad) {
 					map_abs(field->dpad);
 					goto ignore;

-- 
2.56.1


