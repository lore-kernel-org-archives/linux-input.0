Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756121;
	b=ql5zpe8UhQjba/HujBPgUsu3QE2mGaQqfWxDhhrMSULuumZwScKpfBJOkG3Pc67q/nJR
	 HtA0to0nebZ7c+3dFOEx/5it+lzoz93S4mylgoOMiR/vQORYhS73RWCYID8YJKECZggig
	 LewiOdQ3i8R0+CXW5wfi7ZXQKLXSBGDaE6HeMLZDISyEBd6eQ3iQKt0lYp/zgB9KDVIYM
	 hfjEoqIN2X65DInNGbmfz6grXtZlrGp3lNuVxfWkTk4xJ/owyCu3v+FG61JOVnLB/rGPe
	 YzloIO9Oq17OCuVX9DOssqLLdP+Zq3zvOPGla64DAg3eJTNjzcWaGiOoYVINhKaGmQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rmAJhXS2PJV8lLAXa9d38h+AQq2Ff2/fOEDelcG6jYE=;
	b=xASzA/9k4/+LuT2cyJ5ux8f2rs/NHyxkVS9tyE53W+KrHexQWx7gvMNWrDQqyjKPF0aI
	 NfGcp3qFxJtccdJwtnHCKmLQ71aElQmletI8shAorjA/ixECiCqCJFWSmblc2Qn9ILxen
	 FyE7b2NMfc28FnJNc9jtue7vFZOjq23VRQNwopQKgGbUdO7028cyjBdoGYVJwnyBAe447
	 2IYO7kfDawS0WRCoT/dnIcVRAmzbmRWyujlF4qjI50njA02yiiqK4ea+armV9YsguTA0X
	 06piX2KLIBQUUEMTZGPyqRMesCCXX37vHJ1jVbAX5xJB3M9Vo5jp/7zq7lH2ceXdCng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFH7bF4f;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D72606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 22:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFH7bF4f
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b921bd4c31so71366757b3.2
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 14:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756120; x=1799360920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmAJhXS2PJV8lLAXa9d38h+AQq2Ff2/fOEDelcG6jYE=;
        b=OFH7bF4fbkYFtnudXU5rNKb8HyDia/v1BD2dxQmHAAkz/b1LA8QmGG0Mdas22ppDXI
         F70Re2lGBeH0VrX+qzgLHj5nVN25yfKdljtU3/8AzusDBh0zWlapTzAAS7C7nG41X/ac
         mEZoJzp+lWg+1QUdNYFl9kSISU6OGTRCCs6eFmybl91p83bXjXVUbKHSvkjLUmPvxBm6
         CpfjOyIdwPW56PWPX6gXlWMg3e/64FVE1sYk1CsBk9EdjNQCsHEIukWEfWvDkqAnmUs8
         j09aTSagO/buuleKp5YZ8zyJ58siO7uW7Kq4CvI1XWYJMo2L+EEVgkxwXrUoSOjd27kY
         LkWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756120; x=1799360920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmAJhXS2PJV8lLAXa9d38h+AQq2Ff2/fOEDelcG6jYE=;
        b=P1jN6TpHmHlTdWh1cbXkceshxdz/QlBiJUdSFJQXYt38j9cyUinHifCWidsUNs27x9
         hNVctcfcFjJLcMuHmWYvtNdIqXTbtUZ6elypHoJBZNnYgQs7oy+S6SSEXFFJCLctg8U6
         6mkwLNufAKKTS53rpmh7TkY809a9gqKU3u2iNE8heqJJl3v62FPTrQFXXoAgtC0uECef
         znlG+GbrY2gC1Z0nv8WOfGseRETAibmJ6/fo0rqjPiYWqUcPFaNkR0a2gO0t+Xy3fRTB
         5jCl/tIAfcwO55HMIjEw7IeSeF3+QO8O8Lj6l7bUorzqicEI1GI9NSb0dr4oeKQ5bEyI
         FWZA==
X-Gm-Message-State: AB4q+uEt+Xj530B8K1drRvV+kKD+1xXsSDB0j7q7Jbo9KXR5NSEBmjcU
	8tDaMN0o3Su5hcSu+fCzILAZMj9Y6g/Y0jqJR8Ri1pDGOZMdREUez54l
X-Gm-Gg: AZFdTZd7K1O7IJy7jh90sdNgJNOUHEhI7ahic8aJyvRKjKAkhuZJSxVypqx/pTGjeo/
	GF4nJtDzTgD7RSCn3VxVrcpbe1oXVE9AG+jNInLlGrJBiUwWHRUR3WGvwY4BjC2FC9jxT73yWBp
	XYqCr0q4nhwmsfHajIouT6nhvV4lK4cpEprsVcPnfZIN7GmUVnCQUsUlUFDaP+fQPmjl4p1fkwm
	g8LAmzL22QZ2Y+cMPFDl/vZeLJkHMhJnOLkR1cwiYuHYug+8YDbFj6CVBvIak7Af9nztUoNK1yb
	l4dywdo9rINEirGUieIqz362S0NuGq+YOdpcLcC0t+bLTaR/PmWehtnOm4l9g0g8ZhayPNKCqfI
	UtG5S2zWWODu8S8a7XiBeaILZpFiEQugXaMdDYTcsjfsuoxvA/+rfHRdI1Jt0a1ypoY6YMjGKwC
	hCitnnn+zzE4kOH5rWeCu5EZFBQOfV5BCbNkDPx0MoYqMWpBnqrKtOsn207kCE6IrR6+TI7zI5F
	RrY7lvtaBbmm3DDpbFHdCijz1xmMyDThG+YvbzT0z4WIC5DVVTx3PjmVOO2XqKDPMbz1b8mkdJ8
	RhTw0gWec285kPDzZYV+s/2kAbaYPD3+A4lA9noT75J62Z8=
X-Received: by 2002:a05:690e:1183:b0:682:77e3:cb70 with SMTP id 956f58d0204a3-68277e3cdc2mr3236459d50.93.1798756120482;
        Thu, 31 Dec 2026 14:28:40 -0800 (PST)
Received: from enso.attlocal.net ([2600:1700:77a0:7c80::43])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm16790472d50.13.2026.12.31.14.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:28:40 -0800 (PST)
From: Anthony Picos <anthony15picos@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Anthony Picos <anthony15picos@gmail.com>
Subject: [PATCH] Input: xpad - add support for LeadJoy controllers
Date: Thu, 31 Dec 2026 17:28:11 -0500
Message-ID: <20261231222811.180522-1-anthony15picos@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the USB ID 4131:3519 used by LeadJoy controllers. The device
exposes a standard Xbox 360 interface (ff/5d/01) but is not bound
by xpad because the vendor ID is missing from the table.

Tested on a LeadJoy Saber Plus by binding the ID to xpad through new_id.

Claude (claude-opus-5-6) was used to diagnose the problem and to
help write this patch and changelog.

Signed-off-by: Anthony Picos <anthony15picos@gmail.com>
---
 drivers/input/joystick/xpad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 13a584893..2c38d265d 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -419,6 +419,7 @@ static const struct xpad_device {
 	{ 0x366c, 0x0005, "ByoWave Proteus Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE, FLAG_DELAY_INIT },
 	{ 0x3767, 0x0101, "Fanatec Speedster 3 Forceshock Wheel", 0, XTYPE_XBOX },
 	{ 0x37d7, 0x2501, "Flydigi Apex 5", 0, XTYPE_XBOX360 },
+	{ 0x4131, 0x3519, "LeadJoy Controller", 0, XTYPE_XBOX360 },
 	{ 0x413d, 0x2104, "Black Shark Green Ghost Gamepad", 0, XTYPE_XBOX360 },
 	{ 0xffff, 0xffff, "Chinese-made Xbox Controller", 0, XTYPE_XBOX },
 	{ 0x0000, 0x0000, "Generic X-Box pad", 0, XTYPE_UNKNOWN }
@@ -584,6 +585,7 @@ static const struct usb_device_id xpad_table[] = {
 	XPAD_XBOXONE_VENDOR(0x366c),		/* ByoWave controllers */
 	XPAD_XBOX360_VENDOR(0x37d7),		/* Flydigi Controllers */
 	XPAD_XBOX360_VENDOR(0x3958),		/* RedOctane Games Controllers */
+	XPAD_XBOX360_VENDOR(0x4131),		/* LeadJoy Controllers */
 	XPAD_XBOX360_VENDOR(0x413d),		/* Black Shark Green Ghost Controller */
 	{ }
 };
-- 
2.98.0

