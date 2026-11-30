Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.129.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065997;
	b=43d0PeuJy3tYQ+wdKbv672MU1Tlse0hQcRjaXt1heImSiKS0Mjr/2n/jrUqGUv5WCbPg
	 4Or7TUJ2iK5RykkKI5Tt3g/OWXmqnvFglKLWdGpQW7yEfNNVrbevHbgljypVVRjw5cds/
	 FPWdj25KVIJsyZ7ISL+koxuuYQN+c1+mbUMsU+4sk/aURES5/8WYR2uQrtJ4ykutGntn/
	 rmVED8ANePSGdt571OX6hmbMoIqZfyW9/JQ6lABjYxgOReQcICbJADIVICl3EW3V9W8JP
	 7ZvkU0X+1NuygCXdlEuYaCvsaqdzLgKEFujaR0oKZ+HsChJLPphed8Vm9cSfuXUasoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065997;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Cc:Message-ID:In-Reply-To:References:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=fDxT3SnSVANgRs1e8KOr0EhDxqj8z7KxvW5Ji11PVYs=;
	b=bpm+gaDlG+EwVK/rGYHk6CxTGHJDecRzcK/aC9L6KcG0YlN9sCOAlnl+H/l7x8lAJO1M
	 Yn28jjzF43aFDpR+ksaFW603oRI8OPpUX519xvn0aiMQ8B24vHvfktFRRzWp70V9Kt3nd
	 q3+Hdq/U2fp3eNpXWGkbyFRBBezl+tN2PvwZYWaXzUVOZUHit+W1iuMHyKQLnmQlDVTlc
	 ILGo7APEQtdh87GZGEez6KPDeZpw0SSTV0npt41QwzvklxKAPZDjN9h5EYiZYgZ03LeBt
	 x6zHYpIGN5fncMSEOw7Qr4Gprkx6Zw4qxS7M5zXZhYux9ALwhtOM1wbqrE8CsfT1AJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=NA5ZPcvR;
	arc=none smtp.remote-ip=74.6.129.42
Received: from sonic301-3.consmr.mail.bf2.yahoo.com (sonic301-3.consmr.mail.bf2.yahoo.com [74.6.129.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C41606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 19:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C41606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=NA5ZPcvR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796065996; bh=fDxT3SnSVANgRs1e8KOr0EhDxqj8z7KxvW5Ji11PVYs=; h=Date:From:To:Cc:In-Reply-To:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type; b=NA5ZPcvRIgcVCpHFup9fkSpriYbh+PEGzxh7WkAty91gm/eck+Fv10KuT9rWMW44vsV5FDfb9j+xrpGMY+K+i88anjgiAuC3310Q+itvFoh5f8ROpeyuWoHaEG75NHV1xgCgrWAgaEqnOFn3OszVt6iG+sRfwoiJ8jCUwKXK338+CcuiEgacoXMvIQtllNvE1H3mPTdT6CyJsVWw/2iV12SVCFFTHkhJf0BQIE1SD0X/wkRBxIW5S34VJRRH0FPi/P+ZJ+CLj+S83iYw4k4LKPxNtf6ZLefyMHOeCEQEA3u2I9+kC8e+3tDu6nkqX9MsNQSBlLcqtEQfl7rIbeOhYw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796065996; bh=zuO61+hGym2QwaWwm5ldjAyES1HSioSK1HUzSKK5kKy=; h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=Uaaz9kvVKOaVGyw7dEuPxjozjaQX82PpioHYvPJgIX1W68kQ7PwdVlNjBxGF1+LkIBRVO2vp17mjO62SQ9bEm5SSCquvzD3BmpwSP6QxSNqH5uQ9KHW1K0o8t0E7PUK/RbC8RtinVgpwbT94Ctd9H7FHPAUYESA6ALTcsry7wUP8C70VE64QRNrLht+S0Ntk/++e9KvcqxQwb7YmHOCzLus+Bh0r5kU+BbN15kdSpU9z82ybCb6NP8hReGLuy4YvVOqfa5UoNomwEsoHSBFBYIE+vOnSgJnJTANzrm1ke/Q3UDEUqIHl8x6Hj/FXiVEBYgb0SED1BHmOu7HhWXyzXw==
X-YMail-OSG: KoUWeHoVM1lAaVE25mpMi5SSUeTy2zJNMgWi2IYL4re5rywNsLIFzpbQkQDuKoa
 NEhaIcZcsog7VssmSaE7Ock_MpbzqFktCnTVW6xxNmK_CDE2E0poS4hP.ZOgLqxk_rHh0KuiLJeQ
 EuDB1No4cUqmMssmdJz3lviWkpN0RQPwZeXSMWupd3w0OIa0to0B0xYvTn0wHr9tj.HgyWjJqWi4
 uN5Ggsd4tJEiQWMPPRFK8JByPa0nknGNUXzZ_Cii9wfjwK_bUCCgQHC112IwwLpbkA.W2Hna32Fy
 GFqENbBRKHvxI_uur0Svk83KV1x3AlHklhpuOFKxN7d90TKfEwz7_ruO490006_D4kKdb58QO9gd
 yrSw945a9q1Kwu2RBJFGnISPqog94EM9CjP49GgamsN172nrCYYTO0wOECac5f.YMpsODgP8xI4E
 oZpG87WKg4X0bCEZeBSwCq1f.NGfCKw1O41H519s7vlGcaPgX0m0OtB8GrP8mGDvf.utKZhjWFUF
 1jjpK48EAfHsEJcwKOmN2MA6nnhs8sdxuR9AfvfbntjbM68Oml2h5B2XwKeojZQH8pILuMc1HhRB
 krXUDppheHJemaS9.PCoGPl6vRpgESWFgAaoIp5Pg928eqryGUE.Yw8qHv9T7Uu3_VCwEJRRHphy
 le6g5GxZHZ6tXmtwt0jsYFjNv3gouvXqcC4k7.fwgWIPFBFsE.zg0ifZ.4gJVsRXmk6Fr1dYHWlO
 SZEGGUwqKcSyyMSiNJAvtU0LtogdZlyg_43PChJ8j1yNlMPDGvxsSJRc.VdX3qLRzEvEyvXRpqMh
 RWN5q94Mos6_8H7V6sWX8wFeBd_QiguyHTyjh7tdhdlhGQxHiY36.10ArLhPl_qPjYE0wqedg4y7
 4RfzVN7o3fiK64K.TcS2eK1UHfCsWTJJBZZI3e9SiPMXv4suZOJR680eCyyKLpM.qqQV.0UosXDy
 g4PZjpPi7e8aJBML3B_ul6JH5At78YjH.kYSU051pRviqWkUSqehxB6NQ__JoemqknH_6PxnuYPB
 75xgLj1OL1ToXRPV7EZhTQ.gRn7p0yyFbDdBuTSUi4m7Hl38X_H0tmWWowPYUcEr28TFW7T.i8ue
 2.9B5jD10vvMtKwItbYBqkFJAjuUexaWPgK6qti63f6Q9aYaNu5C7Bq4xoaGrMlczrTWJAEFksYs
 A4UZ.jQs7m2HqHPYlcT0_dhsjmjskfqGWMMlz23U7RqW693Lpk88pVlsKE2bPyK_B2VrTsgiIUi1
 2We_Kgy897Y08LtApKZgQYOgsNsqpVksZzW6feT6Nhu.pnyz.jnlL8ALEqyMjtogNWB1hAkpo0KZ
 SSd2_W3VgPI9i966UAzkPhrq7FbnL6iiutLL3G8EKTOJBSRpKO4tSmtkzNHlLduHrOKci0_Jac2_
 Xcr__lvX96hDC_LW8Iatz2xTewcvqDcetnJL0etCf0FWMi3COeHfER0_8KrPJyMvOKeU55_A7E3q
 cRTQprSc7HscPjErqCGg666_P56P8oL1IGCHTIwrL7xwv5_VsvAVVzpwB.IC8N6H2lV84ahJGTi2
 HRnvu9cVZlv8EjTbWIKzmx75pU6AuVIwgbYRcXi_8uMb.ESiWrglK5hRgS9Vh3Ye5_FiNB6fS9MY
 pd2eDDFmHm78Jz3r86a3dszZ.h8hVSb1_TvRgPJ3uekPaao2520k7ZzV.iEEAXVaTHKJT.8DObBk
 NxFsOhsIVLQQzecyA3aEMEvedjh..yp9gdf1Oh351ybP2lf1bRAcXnKyrFMA7fPWDSwRrfTa.hFJ
 6D0fnaRHJU5kTgsmUgSR.VFzOTg79.2mEPaX1wxnM_SpT_8B1E7A7sLWV1z8xW_SAP2HMGDUBTyT
 PX62Lh.9CdBSmI72KTsGeQKMg_qL2L8PrRx_kRNuAa4hrPk709kRdxqbVxWYg_gZl5dhT9zLsVeK
 9XSko2gm7Lf6FJUbDjDf3.Y9XkhveujzyYX0mnW1OUdyxpxfviatdRRKxkbQ8SOc3VqPY9ugQbF6
 qd8PPqnu639CpwJXPt8WHRFL_OPN2GDsl_mVxxwJH_q1tF76srdc6_YEBRBtG3KfhAjuQ7R7tL_O
 9X0tnQgl2Ya20PKDBkWcMZ_lhf7fSn3LZdSKrIdrQOWxZEXsWMyK4eZUoqwrb3.pACnQOk1RhOAy
 Mn2sAvf0jtaGMO4BS6msEG4BUAeNFhRLNBgvq4x4SC0gaiuN5iPJoRnZDknwsfmuDY3A8mL45fG7
 gCir65QHNLE3qxoHspiKOYQ--
X-Sonic-MF: <dicion001@yahoo.com>
X-Sonic-ID: d2ca27f9-6613-4bb8-a971-46dbd42b9eea
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.bf2.yahoo.com with HTTP; Mon, 30 Nov 2026 19:13:16 +0000
Date: Mon, 30 Nov 2026 19:12:30 +0000 (UTC)
From: Richard Thomas <dicion001@yahoo.com>
To: Sriman Achanta <srimanachanta@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Bastien Nocera <hadess@hadess.net>, 
	Christian Mayer <git@mayer-bgk.de>, 
	"linux-input@vger.kernel.org" <linux-input@vger.kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>, 
	=?UTF-8?Q?Erik_H=C3=A5kansson?= <erikhakan@gmail.com>, 
	Martin Oberleiter <martin.oberleiter@netixx.it>, 
	Michal Pecio <michal.pecio@gmail.com>
Message-ID: <1630927346.1412133.1796065950539@mail.yahoo.com>
In-Reply-To: <822491757.1403966.1796063993274@mail.yahoo.com>
References: <822491757.1403966.1796063993274.ref@mail.yahoo.com> <822491757.1403966.1796063993274@mail.yahoo.com>
Subject: Re: [REGRESSION] hid-steelseries-arctis: Arctis 7 (1038:12ad)
 floods "input irq status -75" and drops off USB
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 YMailNovation

Adding Erik (author of 7e749a797282, which added 1038:12ad to the
driver), Martin, and Michal, who have been looking at this.

Since sending my report I found that this is the same issue as:

- kernel bugzilla 222298, where comment #3 reports that Martin's patch
fixes it on 7.3.6:
https://bugzilla.kernel.org/show_bug.cgi?id=222298
- Jannis Haesihus's report on linux-input (7.3.0), which says it only
happens while the headset is switched off:
https://lore.kernel.org/linux-input/CAKW8xf_AE4do5yBnHsfnPiXVAkJifPB4=Gt6Q4T0ZmddUN0Sqw@mail.gmail.com/
- Erik's question on the Arctis 7 (2018) thread about why he can't
reproduce it:
https://lore.kernel.org/linux-input/Rv7nePC3RfOSidIKv_K-KQ@gmail.com/

Erik, in case it helps you reproduce it: it happens reliably here.
The receiver is on
a root port of an Intel 700 Series xHCI (8086:7a60), not behind a hub.
Other full-speed HID devices share the bus behind a separate hub.
About 4 s after hid-steelseries-arctis binds, every interrupt IN
transfer on EP 0x83 (wMaxPacketSize 32, bInterval 1) completes with
-EOVERFLOW, about 1000 per second, until the port drops and the device
re-enumerates. With the driver blacklisted there are no errors and no
disconnects.

That fits both Michal's theory (overlong packets from the receiver
until the port is disabled) and Martin's fix, which stops the
back-to-back status requests and stops polling for battery while the
headset is off.

I'm happy to test Martin's patch (or Erik's msleep variant) on Fedora's
7.3.6 and report back with Tested-by. As far as I can see, neither
patch is in hid.git yet. Since this breaks the receiver completely for
affected users on 7.3, could one of them be considered for
for-7.4/upstream-fixes with Cc: stable?

#regzbot link: https://bugzilla.kernel.org/show_bug.cgi?id=222298
#regzbot link: https://lore.kernel.org/linux-input/CAKW8xf_AE4do5yBnHsfnPiXVAkJifPB4=Gt6Q4T0ZmddUN0Sqw@mail.gmail.com/
#regzbot monitor: https://lore.kernel.org/all/20261029-arctis7-battery-v1-1-599a4554af30@netixx.it/

Thanks,

-- Rich Thomas






On Monday, November 30, 2026 at 12:39:53 PM CST, Richard Thomas <dicion001@yahoo.com> wrote: 






Hi,

Since moving to 7.3, my SteelSeries Arctis 7 wireless dongle (1038:12ad,
bcdDevice 1.19) repeatedly disconnects and re-enumerates, and the kernel
log floods with "input irq status -75" (-EOVERFLOW) from the dongle's HID
interface. I usually have to replug the dongle several times before it
stays connected. Blacklisting hid_steelseries_arctis fixes it completely.

Kernel: 7.3.6-300.fc45.x86_64 (Fedora 45, distro kernel, not tainted)
Also seen on 7.3.4-300.fc45.
Last good: 7.2.15-200.fc44 (Fedora 44 distro kernel)
Host: Intel 700 Series xHCI [8086:7a60], dongle on a root port
Device: 1038:12ad "SteelSeries Arctis 7", USB 1.1 full speed
Interface 5 = HID, EP 0x83 IN, interrupt, wMaxPacketSize 32,
bInterval 1 (full lsusb -v output at the end)

What I see:

- About 4 s after hid-steelseries-arctis binds to interface 5, the -75
flood starts at roughly 1000 lines per second, which matches the
1 ms bInterval, so every interrupt IN transfer seems to overflow.
The dongle then disconnects and re-enumerates, often in a loop.
- With the driver blacklisted (interface 5 handled by usbhid alone),
there are no -75 errors and no disconnects. Audio and mic work
normally through snd-usb-audio. Only the battery/status reporting
is lost.
- On 7.3.4 I also had a boot with 5 disconnects and no -75 flood, so the
disconnects may not always come with the flood.

Reproduction: plug in the dongle with the headset powered on. 

Log of one cycle (7.3.6):

[12:22:00.458743] usb 1-4: new full-speed USB device number 29 using xhci_hcd
[12:22:00.616644] usb 1-4: New USB device found, idVendor=1038, idProduct=12ad, bcdDevice= 1.19
[12:22:00.649043] usb 1-4: Product: SteelSeries Arctis 7
[12:22:00.727758] usb 1-4: 4:0: broken mixer GET_CUR (-16384/0/256 => 0)
[12:22:00.772612] usb 1-4: 2:3: broken mixer GET_CUR (-16384/0/256 => 0)
[12:22:00.848634] hid-steelseries-arctis 0003:1038:12AD.0017: input,hiddev98,hidraw7: USB HID v1.11 Device [SteelSeries SteelSeries Arctis 7] on usb-0000:00:14.0-4/input5
[12:22:04.012960] usb 1-4: input irq status -75 received
[12:22:04.013960] usb 1-4: input irq status -75 received
... (987 of these within 12:22:04 alone) ...
[12:22:11.077376] usb 1-4: USB disconnect, device number 29
[12:22:20.870775] usb 1-4: new full-speed USB device number 30 using xhci_hcd
[12:22:21.341712] hid-steelseries-arctis 0003:1038:12AD.0018: ... on usb-0000:00:14.0-4/input5
... flood resumes, ~57,000 lines in 80 s ...

After "blacklist hid_steelseries_arctis" and a replug at 12:24:12: zero
-75 messages and no disconnects.

The same problem has been reported by others on 7.3.4, 7.3.5 and 7.3.6
(Arch and Bazzite):
https://github.com/ublue-os/bazzite/issues/6411
https://github.com/ublue-os/bazzite/issues/6344

I'm happy to test patches or collect more data (usbmon traces, debug
output, the HID report descriptor).

#regzbot introduced: v7.2..v7.3

Thanks,
Rich Thomas

Yes, Claude helped me researching and documenting this issue and writing the email.



---- lsusb -v -d 1038:12ad ----
---- 
---- 
Bus 001 Device 032: ID 1038:12ad SteelSeries ApS SteelSeries Arctis 7
Negotiated speed: Full Speed (12Mbps)
Device Descriptor:
bLength 18
bDescriptorType 1
bcdUSB 1.10
bDeviceClass 0 [unknown]
bDeviceSubClass 0 [unknown]
bDeviceProtocol 0 
bMaxPacketSize0 64
idVendor 0x1038 SteelSeries ApS
idProduct 0x12ad SteelSeries Arctis 7
bcdDevice 1.19
iManufacturer 4 SteelSeries 
iProduct 5 SteelSeries Arctis 7
iSerial 0 
bNumConfigurations 1
Configuration Descriptor:
bLength 9
bDescriptorType 2
wTotalLength 0x01bd
bNumInterfaces 6
bConfigurationValue 1
iConfiguration 0 
bmAttributes 0x80
(Bus Powered)
MaxPower 100mA
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 0
bAlternateSetting 0
bNumEndpoints 0
bInterfaceClass 1 Audio
bInterfaceSubClass 1 Control Device
bInterfaceProtocol 0 
iInterface 1 
AudioControl Interface Descriptor:
bLength 10
bDescriptorType 36
bDescriptorSubtype 1 (HEADER)
bcdADC 1.00
wTotalLength 0x0046
bInCollection 2
baInterfaceNr(0) 1
baInterfaceNr(1) 2
AudioControl Interface Descriptor:
bLength 12
bDescriptorType 36
bDescriptorSubtype 2 (INPUT_TERMINAL)
bTerminalID 6
wTerminalType 0x0402 Headset
bAssocTerminal 80
bNrChannels 1
wChannelConfig 0x0000
iChannelNames 0 
iTerminal 0 
AudioControl Interface Descriptor:
bLength 9
bDescriptorType 36
bDescriptorSubtype 6 (FEATURE_UNIT)
bUnitID 3
bSourceID 6
bControlSize 1
bmaControls(0) 0x03
Mute Control
Volume Control
bmaControls(1) 0x00
iFeature 0 
AudioControl Interface Descriptor:
bLength 9
bDescriptorType 36
bDescriptorSubtype 3 (OUTPUT_TERMINAL)
bTerminalID 7
wTerminalType 0x0101 USB Streaming
bAssocTerminal 0
bSourceID 3
iTerminal 0 
AudioControl Interface Descriptor:
bLength 12
bDescriptorType 36
bDescriptorSubtype 2 (INPUT_TERMINAL)
bTerminalID 96
wTerminalType 0x0101 USB Streaming
bAssocTerminal 0
bNrChannels 1
wChannelConfig 0x0000
iChannelNames 0 
iTerminal 0 
AudioControl Interface Descriptor:
bLength 9
bDescriptorType 36
bDescriptorSubtype 6 (FEATURE_UNIT)
bUnitID 4
bSourceID 96
bControlSize 1
bmaControls(0) 0x03
Mute Control
Volume Control
bmaControls(1) 0x00
iFeature 0 
AudioControl Interface Descriptor:
bLength 9
bDescriptorType 36
bDescriptorSubtype 3 (OUTPUT_TERMINAL)
bTerminalID 80
wTerminalType 0x0402 Headset
bAssocTerminal 6
bSourceID 4
iTerminal 0 
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 1
bAlternateSetting 0
bNumEndpoints 0
bInterfaceClass 1 Audio
bInterfaceSubClass 2 Streaming
bInterfaceProtocol 0 
iInterface 0 
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 1
bAlternateSetting 1
bNumEndpoints 1
bInterfaceClass 1 Audio
bInterfaceSubClass 2 Streaming
bInterfaceProtocol 0 
iInterface 0 
AudioStreaming Interface Descriptor:
bLength 7
bDescriptorType 36
bDescriptorSubtype 1 (AS_GENERAL)
bTerminalLink 7
bDelay 0 frames
wFormatTag 0x0001 PCM
AudioStreaming Interface Descriptor:
bLength 32
bDescriptorType 36
bDescriptorSubtype 2 (FORMAT_TYPE)
bFormatType 1 (FORMAT_TYPE_I)
bNrChannels 1
bSubframeSize 2
bBitResolution 16
bSamFreqType 8 Discrete
tSamFreq[ 0] 8000
tSamFreq[ 1] 11025
tSamFreq[ 2] 16000
tSamFreq[ 3] 22050
tSamFreq[ 4] 24000
tSamFreq[ 5] 32000
tSamFreq[ 6] 44100
tSamFreq[ 7] 48000
Endpoint Descriptor:
bLength 9
bDescriptorType 5
bEndpointAddress 0x81 EP 1 IN
bmAttributes 13
Transfer Type Isochronous
Synch Type Synchronous
Usage Type Data
wMaxPacketSize 0x0090 1x 144 bytes
bInterval 1
bRefresh 0
bSynchAddress 0
AudioStreaming Endpoint Descriptor:
bLength 7
bDescriptorType 37
bDescriptorSubtype 1 (EP_GENERAL)
bmAttributes 0x01
Sampling Frequency
bLockDelayUnits 0 Undefined
wLockDelay 0x0000
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 2
bAlternateSetting 0
bNumEndpoints 0
bInterfaceClass 1 Audio
bInterfaceSubClass 2 Streaming
bInterfaceProtocol 0 
iInterface 0 
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 2
bAlternateSetting 1
bNumEndpoints 1
bInterfaceClass 1 Audio
bInterfaceSubClass 2 Streaming
bInterfaceProtocol 0 
iInterface 0 
AudioStreaming Interface Descriptor:
bLength 7
bDescriptorType 36
bDescriptorSubtype 1 (AS_GENERAL)
bTerminalLink 96
bDelay 0 frames
wFormatTag 0x0001 PCM
AudioStreaming Interface Descriptor:
bLength 32
bDescriptorType 36
bDescriptorSubtype 2 (FORMAT_TYPE)
bFormatType 1 (FORMAT_TYPE_I)
bNrChannels 1
bSubframeSize 2
bBitResolution 16
bSamFreqType 8 Discrete
tSamFreq[ 0] 8000
tSamFreq[ 1] 11025
tSamFreq[ 2] 16000
tSamFreq[ 3] 22050
tSamFreq[ 4] 24000
tSamFreq[ 5] 32000
tSamFreq[ 6] 44100
tSamFreq[ 7] 48000
Endpoint Descriptor:
bLength 9
bDescriptorType 5
bEndpointAddress 0x06 EP 6 OUT
bmAttributes 13
Transfer Type Isochronous
Synch Type Synchronous
Usage Type Data
wMaxPacketSize 0x0090 1x 144 bytes
bInterval 1
bRefresh 0
bSynchAddress 0
AudioStreaming Endpoint Descriptor:
bLength 7
bDescriptorType 37
bDescriptorSubtype 1 (EP_GENERAL)
bmAttributes 0x01
Sampling Frequency
bLockDelayUnits 0 Undefined
wLockDelay 0x0000
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 3
bAlternateSetting 0
bNumEndpoints 0
bInterfaceClass 1 Audio
bInterfaceSubClass 1 Control Device
bInterfaceProtocol 0 
iInterface 2 
AudioControl Interface Descriptor:
bLength 9
bDescriptorType 36
bDescriptorSubtype 1 (HEADER)
bcdADC 1.00
wTotalLength 0x0028
bInCollection 1
baInterfaceNr(0) 4
AudioControl Interface Descriptor:
bLength 12
bDescriptorType 36
bDescriptorSubtype 2 (INPUT_TERMINAL)
bTerminalID 1
wTerminalType 0x0101 USB Streaming
bAssocTerminal 0
bNrChannels 2
wChannelConfig 0x0003
Left Front (L)
Right Front (R)
iChannelNames 0 
iTerminal 0 
AudioControl Interface Descriptor:
bLength 10
bDescriptorType 36
bDescriptorSubtype 6 (FEATURE_UNIT)
bUnitID 2
bSourceID 1
bControlSize 1
bmaControls(0) 0x03
Mute Control
Volume Control
bmaControls(1) 0x00
bmaControls(2) 0x00
iFeature 0 
AudioControl Interface Descriptor:
bLength 9
bDescriptorType 36
bDescriptorSubtype 3 (OUTPUT_TERMINAL)
bTerminalID 5
wTerminalType 0x0302 Headphones
bAssocTerminal 0
bSourceID 2
iTerminal 0 
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 4
bAlternateSetting 0
bNumEndpoints 0
bInterfaceClass 1 Audio
bInterfaceSubClass 2 Streaming
bInterfaceProtocol 0 
iInterface 0 
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 4
bAlternateSetting 1
bNumEndpoints 1
bInterfaceClass 1 Audio
bInterfaceSubClass 2 Streaming
bInterfaceProtocol 0 
iInterface 0 
AudioStreaming Interface Descriptor:
bLength 7
bDescriptorType 36
bDescriptorSubtype 1 (AS_GENERAL)
bTerminalLink 1
bDelay 0 frames
wFormatTag 0x0001 PCM
AudioStreaming Interface Descriptor:
bLength 32
bDescriptorType 36
bDescriptorSubtype 2 (FORMAT_TYPE)
bFormatType 1 (FORMAT_TYPE_I)
bNrChannels 1
bSubframeSize 2
bBitResolution 16
bSamFreqType 8 Discrete
tSamFreq[ 0] 8000
tSamFreq[ 1] 11025
tSamFreq[ 2] 16000
tSamFreq[ 3] 22050
tSamFreq[ 4] 24000
tSamFreq[ 5] 32000
tSamFreq[ 6] 44100
tSamFreq[ 7] 48000
Endpoint Descriptor:
bLength 9
bDescriptorType 5
bEndpointAddress 0x02 EP 2 OUT
bmAttributes 13
Transfer Type Isochronous
Synch Type Synchronous
Usage Type Data
wMaxPacketSize 0x0090 1x 144 bytes
bInterval 1
bRefresh 0
bSynchAddress 0
AudioStreaming Endpoint Descriptor:
bLength 7
bDescriptorType 37
bDescriptorSubtype 1 (EP_GENERAL)
bmAttributes 0x01
Sampling Frequency
bLockDelayUnits 0 Undefined
wLockDelay 0x0000
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 4
bAlternateSetting 2
bNumEndpoints 1
bInterfaceClass 1 Audio
bInterfaceSubClass 2 Streaming
bInterfaceProtocol 0 
iInterface 0 
AudioStreaming Interface Descriptor:
bLength 7
bDescriptorType 36
bDescriptorSubtype 1 (AS_GENERAL)
bTerminalLink 1
bDelay 0 frames
wFormatTag 0x0001 PCM
AudioStreaming Interface Descriptor:
bLength 32
bDescriptorType 36
bDescriptorSubtype 2 (FORMAT_TYPE)
bFormatType 1 (FORMAT_TYPE_I)
bNrChannels 2
bSubframeSize 2
bBitResolution 16
bSamFreqType 8 Discrete
tSamFreq[ 0] 8000
tSamFreq[ 1] 11025
tSamFreq[ 2] 16000
tSamFreq[ 3] 22050
tSamFreq[ 4] 24000
tSamFreq[ 5] 32000
tSamFreq[ 6] 44100
tSamFreq[ 7] 48000
Endpoint Descriptor:
bLength 9
bDescriptorType 5
bEndpointAddress 0x02 EP 2 OUT
bmAttributes 13
Transfer Type Isochronous
Synch Type Synchronous
Usage Type Data
wMaxPacketSize 0x0120 1x 288 bytes
bInterval 1
bRefresh 0
bSynchAddress 0
AudioStreaming Endpoint Descriptor:
bLength 7
bDescriptorType 37
bDescriptorSubtype 1 (EP_GENERAL)
bmAttributes 0x01
Sampling Frequency
bLockDelayUnits 0 Undefined
wLockDelay 0x0000
Interface Descriptor:
bLength 9
bDescriptorType 4
bInterfaceNumber 5
bAlternateSetting 0
bNumEndpoints 1
bInterfaceClass 3 Human Interface Device
bInterfaceSubClass 0 [unknown]
bInterfaceProtocol 0 
iInterface 3 
HID Device Descriptor:
bLength 9
bDescriptorType 33
bcdHID 1.11
bCountryCode 0 Not supported
bNumDescriptors 1
bDescriptorType 34 Report
wDescriptorLength 398
Report Descriptors: 
** UNAVAILABLE **
Endpoint Descriptor:
bLength 7
bDescriptorType 5
bEndpointAddress 0x83 EP 3 IN
bmAttributes 3
Transfer Type Interrupt
Synch Type None
Usage Type Data
wMaxPacketSize 0x0020 1x 32 bytes
bInterval 1





