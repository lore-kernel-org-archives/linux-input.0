Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053024;
	b=n2T9UnfpsUj0YdNCnJjJbRaHw0vk6EcWooAXOGWYXYIjkqexyimdbh8uuUoQ0q9mkE28
	 ivDBF/1IPMDBGSn65DFRgKPoJuOk3BTkMVkYk7+pvg0QEOq5sRjCDv93MZTfCS7bM5ryd
	 ak+XWzldo6t02FwkXtxp7Hwx6oiJMqu5yxP97ZpQTPPk4pPvVB3hvboMyiU9SOFHXTg57
	 WerLT6/lTsKJqFMvXasD0v4GxFVXm+IF/m2zMYm3LjedDi20keHlakYYHR5DE5DbpVkOs
	 BaszN4M6oap6AbxGm1DxGV95XRNFV70DDZ5kT/rI5Tu4jugRum+SQJWhM285KVgcbew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
	b=rHK4NZQCIbYbD2TnTjrjCR3XeuMJ3ihNugyQu5KzzEOBQ7Z/L29mJgUhqzwBG9+VSWLp
	 OnXwN0n+C4tD7CFtOQegDXkyC7KP62r6fahNHvO8KJRm9ZJ+x/meI82lUn4/soajw2aSG
	 X3wTnu7wnFM6rpgUtpmFQh9HV4fgXTCe0RIw0Abo4J9DppM2OfA58uePDISMf9mpWmDef
	 LiN67jPFQPwpzB5/ectALbyyxUs2IETnfv3/p+IMh91WSTJN2YJuzSzTahmzu3nRvJnbF
	 1vSBKCvrmH0lFiHF5fKpq8UarDMKo6Gh/bIvtLrVa5Yz8LslXbjyEbPLzA9T4xIUMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YyTCQfau;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCF4606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 05:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YyTCQfau
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde84cb8803so654858a12.1
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 21:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797053023; x=1797657823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=YyTCQfauVBqPsv2rnh4KpAkMMkxr1lI4yf3lKwT4X+UJp68OSXQlmApu0NHSrwir8b
         SH62dcKbaDETUyFbuA3I2KfY8/fn+IGyyUBbZSR37r72M4Po+v/2gHqcQ1meT7/pMdz/
         bDfRi37+CxCr1l1B0bDtJUiJSKU1lnJITlH0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053023; x=1797657823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=YggfVl7K5msPStfmekrWXoIS4TLqhJQGQWScbhkcCs9iJ3VNgGAJVUwpQNcHuKci9z
         d5d/yzvsR7EEZOYfr7zZtG0nNmlSSZ6hYRxCqu3NTaDaB4Oy6CWjaTK3Uesm/rvE+14h
         53d1QSckWrHEhZXIOkRYVAZKcFLD7fI7M3XSupgEW8e+1gtE5mZF4TWzZIhHZa2236mA
         /zi9eEZgxBURVx4Wl/7d0CICQn10xYqq7K60ZsSBjGurTM7Q3QMDc0Z5uQZGGUwqn5FB
         GxX4lTojS2UUprxXd8XXS8Yhl544VQkQu4e3tt/2hCTZO312xcdJM9mvADBwn0MhXcOJ
         2eAQ==
X-Forwarded-Encrypted: i=1; AL+hErE3IkqOnZ7c0OFKuTO9LJVHnbSCHBx9r2iDri251JFRMeSS7Y1vuoI0h8Ci18icntU7hC+6l5J8kystXA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0ApjbOrAE14nG3TJADuyg5N4ksO/9/0BBOnqxwaurW//VUGCN
	khl84/zLRPQcTmIBoUs7Sa9AEgf8Gb3PPYKamxkRWiQYvlnQGpig2TKHLJdFRkc7T3d9cGnC2uW
	j5mM=
X-Gm-Gg: AZFdTZdE16Sz/GWUuyySD7wb9kwhudYf998S3UvzVvK+Tk6D5U9F17qgj0cE8Le3/xj
	CTRt2I8XhhitNLIGl4uTLqRteqVMweD9BJTRgGwJEAnvhw2DtU9MmX+LEUJGRcT1V5euf0JZZk2
	mSKfsJqN5p+xHbeitHwIYo1xlsMqbqYNM4eXvSY4s4xmBtP86RsW+YMk3h2yuayz+FbqtehcRAY
	efQWHvJyemO3+8dR0PFCi52AqVcCfre1bUqihFXB+t10mj1Y/dz3JiSqnAgxmVv5osoGfNgtK17
	hjdl9gDPaMvHuMdzrw9IZ9YRehw1x86M3SpfNQ0jyWgFiu3NFV+DKn9qOWBNiPTILXgHu5vWUTD
	ttZpUy4eJG7aaA/n8B0xaf47bOHM9i9FBfEr5+2eHDTcYaV9uB5iD3jHy6EA5uEsF9nycKEaNjl
	4XjDZeXqyWFYXsW6V3KuIK0m8qpP2KF2k5/Jp8RWUGipS9FK00Tr6rxf3PF/3B943r0HM7w8sFt
	mQMVNMtHFeSGCQIip6WeVR+EPQauERGwl3QuZab1ux7rF2GS/wZYjyMOuCsYaAZWFSdRVzTtqU/
	N511AicBRbM4MJU3P07e4nOWFjuywcisY6BD2Z8foYR87LoZkaQrUD7V3GNWPmg=
X-Received: by 2002:a05:6300:210f:b0:3e0:c102:33d8 with SMTP id adf61e73a8af0-41f334cce46mr4699142637.56.1797053023537;
        Fri, 11 Dec 2026 21:23:43 -0800 (PST)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com. [74.125.82.41])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm2872062a12.27.2026.12.11.21.23.42
        for <linux-input@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 21:23:42 -0800 (PST)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1651529c88.1
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 21:23:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3Rq+a5bzyvW6KLfKzlEiT06quP2lwlGH9LmSz7WcQFUPHOgUDtZx+D3XEeorpAhXwcQU3OYqUknUxbQ==@vger.kernel.org
X-Received: by 2002:a05:7300:d508:b0:387:51ce:d2df with SMTP id
 5a478bee46e88-389e36532f1mr4417710eec.26.1797053021480; Fri, 11 Dec 2026
 21:23:41 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
 <20261212020031.798079-1-liujianfeng1994@gmail.com>
In-Reply-To: <20261212020031.798079-1-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Sat, 12 Dec 2026 13:23:03 +0800
X-Gmail-Original-Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
X-Gm-Features: Aa3M54rBFImIToUdZont4Cf2j2AXiQxmy4YEb-6ZsRykoqBkTeetwE_gEnrfNOk
Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: alchark@flipper.net, chaoyi.chen@rock-chips.com, clamor95@gmail.com, 
	devicetree@vger.kernel.org, dmitry.baryshkov@oss.qualcomm.com, 
	gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	lujianhua000@gmail.com, mka@chromium.org, rudi@heitbaum.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:00=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> Hi Fei,
>
> On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
> >> +#define VENDOR_ID_XIAOMI_PAD   0x3206
> >
> >Use VENDOR_ID_XIAOMI instead.
>
> There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
> 0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
> vendor id 0x3206 is registered as:
> Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
> vendor as VENDOR_ID_NANOSIC?

Oh I see. Yes, please use _NANOSIC instead, since that is the actual vendor=
.

Regards,
Fei

>
> [1] https://the-sz.com/products/usbid/index.php?v=3D0x2717
> [2] https://the-sz.com/products/usbid/index.php?v=3D0x3206
>
> Best regards,
> Jianfeng
