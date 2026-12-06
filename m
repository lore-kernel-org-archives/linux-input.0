Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=145.253.228.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576885;
	b=gw0Tpdb2r7jQ3tx9+f5+IC5Jyytwffj1VKd5FzkmxjSC/2PopXmiciAjAU+q/+AwzHU6
	 V7vKIbXhpdSXe7ZNkGcIxGt2IuWQwGYsc7HkdFf3NAZZPYoT7XVGDMaVYs/Ux3qDNHMF6
	 3yhJLPWNxHFxmPZaWmwcoT6EckajBJKJEuddiXQo3LK9HolOJlLjLIvOd/jyE84QMGNpU
	 MY14JgXkTF9E0O9MO3Rq23Z27DGu144UAleLU0DYdRr8sVks2/Gmdj7f4V5i+SgJ8pvLj
	 Mqw1ChzyLZEasaCaej/GfiHXf63VqvBKyDNa4xnENSRO78s6EF4EeT8dzTX4DEUw5bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576885;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-purgate-server:X-purgate-type:X-purgate:
	 X-purgate-size:X-purgate-ID;
	bh=hn9nhjEwrn6Gq2qYaQ5iPhLp5kACXfaZ72XPfxlUTYM=;
	b=MhKEtTYPVwPvAEbo1uOEnT8oEx74xgoLCHDf8oY53RzcDQp0V2vPafeuu4Y7IZa2HWEJ
	 TDECdUe27n/h4D0Ynn9rz9mWt5OudIplY8hPhq+C15iQ9hdGwcr0zvn+VyGOuNemh9FF6
	 6iL/nxoEVZdtxn6K5xTVWjSWkmmGDUT2b2hsBvgPGkI98yEqtfDsqqwr/zeEvd8cI97CZ
	 OebjN+XflNBEIWxZp6pcTje404NC9HR97b52PIuu7+TGKPvQ6FKZyzc8YNABA1hCQhQ/9
	 LrNGI+bbHhOQDhqe6yrtPP3hOyBYgtPiR3ISI7Qb+UDMfCqtInpS4t5dj10i1ZfCjIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arcor.de;
	spf=pass smtp.mailfrom=arcor.de;
	dkim=pass header.d=arcor.de header.i=@arcor.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=p8bZH8dE;
	arc=none smtp.remote-ip=145.253.228.164
Received: from mr4.vodafonemail.de (mr4.vodafonemail.de [145.253.228.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527B0606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 17:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=arcor.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arcor.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arcor.de header.i=@arcor.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=p8bZH8dE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arcor.de;
	s=vfde-mb-mr2-23sep; t=1796576876;
	bh=hn9nhjEwrn6Gq2qYaQ5iPhLp5kACXfaZ72XPfxlUTYM=;
	h=Message-ID:Date:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:From;
	b=p8bZH8dEofOkCLlBdMAkwLqUZUhtioA3tmbPLqCx0VjGO+avFbOaT8kMIip57K+4a
	 A+HCXZK7mEphqnQZ8N4SyoUWkq3Tr1nBt3CuISem95GEg2Lb5BLj7dBODDkBy46kHq
	 jb77uBfrbALgPhRCgr3Oabjc4EaHXosEhEJg4xxg=
Received: from smtp.vodafone.de (unknown [10.5.0.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by mr4.vodafonemail.de (Postfix) with ESMTPS id 4jjBWJ2qTYz3sHq2
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 17:07:56 +0000 (UTC)
Received: from [192.168.178.20] (ip-178-026-190-087.vkd85.pools.vodafone-ip.de [178.26.190.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.vodafone.de (Postfix) with ESMTPSA id 4jjBWJ0nXwzB2sK
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 17:07:52 +0000 (UTC)
Message-ID: <ded67b30-ba5d-4e5a-8d19-7db4f4f03a1b@arcor.de>
Date: Sun, 6 Dec 2026 18:07:52 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: de-DE
To: linux-input@vger.kernel.org
From: MG <noems@arcor.de>
Subject: [REGRESSION] Wacom AES Pen (0xc0210eaf) on Dell Latitude 7350
 Detachable drops out for several minutes on 7.x kernel
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-server: smtpa01
X-purgate-type: clean
X-purgate: clean
X-purgate-size: 2877
X-purgate-ID: 155817::1796576876-03FA2EB7-AACFEA5F/0/0

Hi,

I am reporting a regression on a Dell Latitude 7350 Detachable (Intel 
Meteor Lake) regarding the Wacom AES stylus (Dell Premier Rechargeable 
Active Pen PN7522W, detected as 'AES Pen', ID 0xc0210eaf).

### Problem Description
On Linux 6.8 (6.8.0-151-generic), the stylus works reliably without any 
dropouts.
After upgrading to Linux 7.x ([HIER AUSGABE VON: uname -r]), the stylus 
randomly stops responding mid-stroke and remains unresponsive for 
several minutes before recovering.

Importantly, finger touch input on the exact same touchscreen continues 
to work normally during the stylus dropout, which indicates that the 
underlying bus/controller is still active and the issue is specific to 
the Wacom AES pen channel/driver.

### Steps to Reproduce
1. Boot Linux 7.x on a Dell Latitude 7350 Detachable.
2. Write or draw continuously with the Wacom AES stylus.
3. Observe intermittent dropouts where only the stylus stops reporting 
events for several minutes at a time (while finger touch continues to work).

### What Was Already Ruled Out
- Bus / Controller lockup: Finger touch events continue working without 
interruption while the pen is unresponsive.
- Runtime Power Management: Disabling runtime PM across I2C/PCI devices 
does not prevent the dropouts.
- Bluetooth: The PN7522W pen was unpaired/disconnected from Bluetooth 
(running purely in passive Wacom AES capacitive mode), and the dropouts 
still occur.
- Userspace / Wayland: Verified via `libinput debug-events` that the pen 
event stream abruptly terminates at the kernel/evdev level 
(`TABLET_TOOL_PROXIMITY proximity-out` mid-stroke, followed by complete 
silence from the pen device for several minutes).

### Relevant Logs (`libinput debug-events`)
Mid-stroke drop observed on `/dev/input/event4`:

  event4   TABLET_TOOL_AXIS         27  +2153.030s  262.76*/105.24* 
tilt: 16.76 /12.06      pressure: 0.00
  event4   TABLET_TOOL_AXIS         28  +2153.035s  262.25*/106.75* 
tilt: 16.76 /12.06      pressure: 0.00
  event4   TABLET_TOOL_PROXIMITY        +2153.066s  261.18 /109.60  
tilt: 16.76 /12.06      pressure: 0.00  pen ('AES Pen', 0xc0210eaf, id 
0x806b) proximity-out
  [... followed by a multi-minute freeze of pen events while finger 
touch still works ...]

### System & Hardware Details
- Device: Dell Latitude 7350 Detachable
- Stylus: Dell Premier Rechargeable Active Pen (PN7522W, Wacom AES)
- Working kernel: 6.8.0-151-generic (Ubuntu / KDE neon)
- Broken kernel: [HIER AUSGABE VON: uname -r]
- Input device path: [HIER AUSGABE VON: udevadm info -q path -n 
/dev/input/event4]
- Loaded HID/Wacom modules:
[HIER AUSGABE VON: lsmod | grep -iE "wacom|thc|hid"]

Please let me know if you need any additional logs, HID descriptors, or 
testing.

Best regards,
Matthias

