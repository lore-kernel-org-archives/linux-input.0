Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714659;
	b=m+/N2N1xPBqzMN5FXEoJl96NTH+D1On5RToZKgroq52HXW9/1fkpMcxZokC4ZIt8EoaU
	 4UPQBQAzGui0TcVstVORLPbrx4k3FZ8QzGyAGXZACMGUrNk0K+HbO4hiuEWGr5ajsWjzf
	 gbFcwJk07zvSBhcHnTrwoQFGhaVxefLqfog5s3WGZq1SFsREzQwoRceOTRIvMxxouUgRR
	 9uBEMxrzwvPz4p24xhlVDSY4WdAGDHDwTLZIWKW3/dvCSxPa9orBkkInPmSumV12L/Gr1
	 pCasRCL8lqyK/OEatxQyS1gd469QtzAhW+gmiobmNb96bonkbjyrPBRhMTSLZ6RdcAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
	b=afT9aL9xztfzqzMZVuqcVH7x6LHiSsNf3z4p6nO6vLGspoySDQCsx6pnRwP9fTmQgzfJ
	 jDxem7zcFurBnQur+j1R70ubv6BZq0q+kIBUKsF4v5SCJJJ3iHAU5il8DlZhvi1Fi/+HA
	 v7xH0D/23MxowVsbI6j6nocaJUqIis26HfIVyaAndWUAdukqrK+YrV0h3fZYP/htZjXrQ
	 LR2ao5dnAjvWhLMcO63fvWm1yFE1nFrZ8xGY5qcAaJ+Vp96Idgrk2ctY7NI3AC9EEfucR
	 iuXxpNu5pgusJOJ40uN3Ov6ANLRhMl501xN7UPvj65leAYaM/CfiUSmZaye1hPO7nOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFpsmkos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA8A606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 07:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFpsmkos
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d26094beso33622047b3.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 23:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714658; cv=none;
        d=google.com; s=arc-20260327;
        b=asgR777U/ji3GKK0wEKbXEyvUp/DEJQucLvOFMQcw90hN+3MpocZ+u/mTR85yCRnmh
         2kQvuvCCulpT54fgu850870SMqA7q2vzNFB9jhgbYuBqH7UDDzAWG/4mjVoLDANcCgMr
         +Oi/LbVLraIUhUcaC51E70oWUli+r2TP+UoKw8PtGnaoQdyXLLfj2eRa5pxDzfmuFer7
         oGv2CSG8Hddiz0amRrbMEgCRH9DcooHgtwrkyWQ1ZHmO6Y/vrYWjja8rYyenQ0rwomIg
         prZ5LYmRv3zURifSjA0ycChRLhDN30f/csmArXvzvuLWj5TbXMej/VvpRguv5sdC47Kh
         xgnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        fh=j2SEztfvHk56LzUIofCwhiRYPwh10sXSe2hp8Ym1drY=;
        b=bDBIYzPNZcELiaFKC945XiLfOnWl32Hq36vhbh+f6gdBGSWdOc2pgJenxo8oISvqVx
         5K9FqlJjZsHUXNh7K8ng6pduRwBovSuyQGg8eHl819W/Ue/GJlBCAyBz3VBCiLYdwgI5
         XX9fjOVlaLIKG9GtnhB1HJTEpUmPIG6405zdM16Xo7aI0aNvsbe2057n4O0p0P6hsv5f
         NhZZgLqzBCfYGPtQXVdj0aLEYvqb4hcpNHC1KHNGvaspVVnmzrrmjtjDgtG7mDeUi6BD
         WvtHXJT208WqS1oQMwjy1mUt3MWUpyel0wZU2n4Cdqsx2RqLbuFbFaiTvwvZ6r46suoI
         krPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714658; x=1797319458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=aFpsmkos2Q7t6QgLKIF7SfMMGO9kH1U42er6MLHRR1XAr1C0zB5iv3+zytE/TuIH4o
         ntiuScZEQ0uppVsX/SnsukcQue6Wy5y+Z8xh2grLAbJa7KxAVP8vaag5eAm95izdV0qC
         Zu9LcICUxKN8daE8hkuc4O5HYHz+io4e0daG9emSc+Xp/pm7y0STX9EWmW3rXzNn8G5J
         gdcTgoNqkQW2KI46TdxEtXXJQLz+xwR62c61YPw68LGtH3B9lHYAO13VduOt1LSHQyY0
         QHqSOhoUMBzj6iWX+Qy/zQRmVQS7qOvHoNzl1eZ16EqJ9B7Yv6bZ6AP2X6qu76r1meYS
         ArFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714658; x=1797319458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=yAdiwU+v7XZeOwHlyIieQOpVRjPbOR9wU7ls8JfeNFtlpR3KtzKNIb4Z7BJyyypQWB
         LUfGURauwy1RQM9GF7ijoShgk7koqPxjcgZxQO/D3sPD6cQ9zAVAQ2PFgLndEffFBttU
         mEIYzLVTEqnVlygIVkY1poQ80+6T/6ZJnrlbRJC2p6TbbxJfjr597p4nL3P1X7LduRUw
         xwv4MBvxSHgbQdA++C7K8HiuRzERTKjJmryp9IlKWm1jw2NDGHsl8m3VEn0pcuganeEL
         datvnZACaSwy2Q/8GSv3CSLnNXr25dag0yhItWUYXWCjFC7uWgZiQ0dcD6rrz7O6gYYA
         nagA==
X-Forwarded-Encrypted: i=1; AL+hErG5KaqvabcAe6+vFzeRJS/hnxl9Fvjc9uRNf3SCYUtEnmu76fvHTEQSXHdB3u5+T1nZGb+txnapuze+/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpMLkpy8BJ5Ft6HHV8i1nuzfvp2quGcLLxhZzket7IUdTkHNxA
	afcSkuNjPj/SRGSf68IcKrk3KBtxVeBUAhkft2zMso2DlglK8joi1SC1vakjlFwEjqBBB4KFux+
	Yuxu/6Cmak1ps282j8mFrBS+mrZcn+JM=
X-Gm-Gg: AZFdTZeUuXv+aUSqiWYs3Sqz+tYLon9ZzyPRrvi5e6mIFmZ20zHeW3F6kJ7Ygyi4qrV
	JGT0TwB1IDeyfh/MtpkQw81dzEeoAUieKKrXnlYRCRWEqugGzOl7oQNEH78XvOiN038pTIHQVfb
	D4KWxfdi69I5rOMlRNB8LWqfDI5sdbEz4/7ozB50ZrD30s59NKm7HaERquaWavoC1yqGf6KYE8p
	5/YGbzNiOWJb8ngktTpU2PtOKO5vpn3wUsEjfQ1Kd6bmLjrQQU4FAPDVD/XQzzPxdKedKAtuQN6
	Sf64M6b1sRyNc61EB2FDdaqqooXU7h48H2TSMxoaRsgqM+7a7GCsrskxfIb6LfVssjk8P6ksWpD
	AzQNLORcQ/e2cW714OVwVsgpRlkJdLjleCKHPJqU35p0CLfV6UhfLP3HoVp8jkLWUHJBBasovVy
	CAoQT5KX8SAUn/6txht/Y9o4vUpH16T7Bka+wAqnxSUgwmDMw=
X-Received: by 2002:a05:690c:79c:b0:8b4:e2dc:3f18 with SMTP id
 00721157ae682-8b659db80c2mr67438557b3.3.1796714658190; Mon, 07 Dec 2026
 23:24:18 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com> <20261207-haven-arrive-8f07b1223590@spud>
In-Reply-To: <20261207-haven-arrive-8f07b1223590@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:24:07 +1100
X-Gm-Features: Aa3M54rR0n5lgsnfDyARISqrTQN3UdKFnIgfo7JCxX3TwBw6WLy0WJdeoLNV5Jg
Message-ID: <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> What does "non-localised" mean? That whatever the device reports is
> accurate, and the populating this means the device does not report
> accurately?

No, the device here does not report anything at all. This property is
filled by the bootloader.

0 is the default value to mean that the HID device has no specific
localization ("Not Supported" in the spec [1]), i.e. that the specific
localization is either unknown or irrelevant.

In the specific case of Apple hardware, it means that the bootloader
hasn't been able to determine the localization of the specified
device, or that the device is not localized.

> I dunno enough about USB HID to know why this is needed, but it is odd
> to me that something like this has only become required now.

This isn't for USB HID (which can report it at runtime). It is just
the HID country code according to the USB mapping table [1], which non
USB HID transports (here Apple DockChannel) use but can't necessarily
query from the hardware.

It is needed now, because for Apple DockChannel HID devices, there's
no way to find out the localization at runtime, and it must be filled
in the DT by the bootloader (which Apple does for macOS, too).

It's unprefixed in a common hid.yaml schema per Rob and Krzysztof's
feedback on earlier versions. [2] [3] (in [3], Rob is referring to
[4]).

[1] Section 6.2.1 of
https://www.usb.org/sites/default/files/documents/hid1_11.pdf
[2] https://lore.kernel.org/all/3b5ac166-17aa-4418-bdb8-c7b9de22b991@kernel=
.org/
[3] https://lore.kernel.org/all/20261006160049.GA2406717-robh@kernel.org/
[4] https://lore.kernel.org/all/20260925121638.9F4B51F000FF@smtp.kernel.org=
/

Thanks,
Michael
