Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001542;
	b=5WminZ0uq7dNcWjdOooWsYy4APVH7ZHlIsVHJpWXq/MXr3PisTIIN65biWPN4CJNaQm0
	 GDC4FpYR8WNmx6/6zIJTQ7FuJZjSIpkGfVHNy8arX2zqgtJ3Aj7oCNQp8Fu2uPsb8xjh0
	 jmFbCgk/U5Jbk8kStIxv0MsTIkrdO5lYSdd9wvJEHYdJja4KPc5lahdVLzJ4AO5eIggvm
	 omKIdy1JeabnADKK/F4jUYnZialtKKowGbPH2oTAq3Ej1wOnX0yvpJL8JwCu+FnOskQCc
	 wc80Ar/E241LymU28Bn9VKpLuGY5lcwIFxsntAXKD4u2q7gw8tO3d0sEF6y52mitILA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
	b=vKFYdep7v0fqKs9STgVUjXJ+MuS3+q4H6QyNW1EZ78IyBnHbKFe2JPAUq3kWR+l8TZ7S
	 d+0NHv0szKs+cY5AGOZNVLQoLdP48NMuvIlk+sr/E/5GC4K8bAjOsaszp4TxPGV6L0nmv
	 s0jmH6oU9rQNl0rKPWCEf82bRl7h+tXMpiNypi1ebiCb+GqAF52pGN1Jm/cnzWJo1qsSa
	 m98bm+Eq/1M82JRkYw90N14sUyntfzYdL6xPINA3XbRCKC/H6bUPlmFSc58pxHyDX/s1l
	 crBRVWI0aCKoOMBABSYt/ap30YV/5skrPYqaG9o0jvY5LdaV5zPpFeV4NU5ROIJZqVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6Y9S3Be;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75676606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 15:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75676606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6Y9S3Be
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4cd576f2aso8225587b3.0
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 07:05:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001541; cv=none;
        d=google.com; s=arc-20260327;
        b=OH8aFA9tLh3TPox00Cwkoru2xL+OOecPZ06007SOfWecWTGqc6c0AfS2lK4lT96tI1
         JdHkrnMSlAgV242Yi2rYx5l43qMKG/kT8a+PQxM26ZaYnnkSbXjhHLebmZ1IuWio/FJx
         oPYw6WuWjrDzSpzfDfgJuxIr+FaLw0I3Zop15/79OMF3aYf6nmZda6jcozfXh7Ff0arY
         Y/QpLtVoLNd2I5Y+O1/FW4x+Gto1Gkq+qdJ83aIH7nNvsRYxYSLSkTjhKx7yck85Kicw
         3fc1tsc2Fx+aKLA0TfMj77+hTPDMesQTTHII3Sek9/i6b/MZK/kYQFIPiqfHtpbL/m6v
         ddQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        fh=n+RD8tFZWvbyn5l7pWz+SNRpZcmc56vR8xdiGNh9vCA=;
        b=IL7SnOdGt8wtfs8eacnqo3ei/Vl3Bi5B6ntkJlStOscgbtl33b0jZn9NomLnN+CYbJ
         Dyzk0sKfiiH7FWxb8pJHU2aH07KXoXBVyUYMKtFcfHm2MbvhvNGCv69UNULdCAPefkP1
         WLlGmElmNma3QVJ1I1oOt4bVIidtxZFrh7qZc/7aH5Xlk4MBBc24k5WhAFFwh+phZt9q
         M7GbTAdcBHlkiaGwtrvtNblDWpvsPQs1m3Toi/rGmjOcsdDVFhgb79TSs/3DwK/+b/6i
         ebZOAJsH4/B6beZc4I49j6XdjRqnwxFMhH+n3p5vXypBZUStmckB4dvdGvqiyqgWAciu
         dMWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001541; x=1797606341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        b=v6Y9S3Be0KXEITfAHZUo+Sjxe1N93ZS9Zm58XS6ku0Y+/0RvoY05b6rVrH2nKaEZBn
         09KofMv9kdvXwKHtmlLLVExOpM1EBgW0488h1hgk0kRvTKkmESGymaT+0b7RceuFEeRk
         +PpjsKPcbjcS7pNFX/O953H2NwJF/S7s8z2N9EwQvvUpGX80S6sEnqjWygDG6FbxOMiF
         ER36WngOYLoNARocVuEtO0Xo3gjB26ga82XMqyF+5G1/PiDiEHUj3D9NO0c+JX5QWiZd
         bpMzVF/JkVUS36LOT037NhfWppaFDrOLvm/dl/ys8YSo0Q2HnY4mYGwvezHEGUg2wncz
         iVgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001541; x=1797606341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        b=h1WYJSPhurKmbwkbdi2Jy8xzJKn5oLQqusYdmwXZhBTrbYLEu/KGgBQS76Uay739LP
         +ICBTPfikaSXsMAnRYQaoSjwqsO62jbOxozuknO8xnwph6tweYtwAEpJ0kUHmBn8O6G1
         Gey3QAj3T+DC9Wjn3L25dPVTNlBuC+//lGuFJBiTSlQQMqolzO1gB8cUNoE4xfVt6eYZ
         ntITMg43A6i26ssfQAc9BlqgUZOI2ME6/gLDBjUei6wURzSPeo4wXxF/7xbICaTx6UNs
         E7xANeZUcIqetpzRDLKujHJXhjXuD7zrckw8pQ8lL2Hs4DMbpfG/nfWBluReSjW7Q0El
         dMKw==
X-Forwarded-Encrypted: i=1; AL+hErHxTNwBkDaekfnKeMh4rRsEqYYGUvPLDqjHY4wYUhYOvcd9DSnkYtqeW9iNh04K8d8D4e+usDdP8rvUuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEY9/i2roy0FBinWQCFoNaUSsTnVCcAmtdiB+x0I3LYd8YKJ8k0
	kDcIXdykolT2itseoFuXtxJhJcyc4mBq7+2erC7YfK0NCx+5qdMU3Ycf8rYtk+1HW6uKs7uQIHB
	rJzGVLONQxNUx3PsJe0P2vBnAksh2oI8=
X-Gm-Gg: AZFdTZeJEDXD37WUTWGOSQO0QlKQCbSzn88ak1sfIl8/XzzNZY4AlBD9sou5TpG3512
	YWxQ/AfXpewJEZ5Spzghne8JTky5LLBUsQGrYyZuisetC4hQ3spce+gEb2yr7g4QIH0kbH8P+mx
	CbeYhqf+P1TIBjgos8LoWGczhHOl7a8uvwOZM8jgfmaE+l33TPews90cfPYKZHt5hjrFcio/GOB
	DCwyzXWaVFeUJlPr6EybD7U7WcPWHkKtYs2ERw/AbygCnKoysjmvys9jHaG7sYahoMCjWPlu5iL
	rlMN7coNonHqv0YFgezYCQJWa1CLCIzv3Jl8rCwQwryZV3DSOScTpfA9CdBtuAyNOiiO4Rksm1l
	BHo3ehMfk/mfpm90aE5RXcKheXnRzyBPBs2cQS/252a4U6M+gbe5yrUxarLBCgMvZ2wOnk2PVZb
	6a/Xeddp9LZUYgZTQPK24=
X-Received: by 2002:a05:690c:3382:b0:8b5:6578:5c9f with SMTP id
 00721157ae682-8b75eb3cc03mr16555707b3.57.1797001541288; Fri, 11 Dec 2026
 07:05:41 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com> <CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
 <87mrqbyiow.wl-tiwai@suse.de>
In-Reply-To: <87mrqbyiow.wl-tiwai@suse.de>
From: =?UTF-8?B?0JDQvdC00YDQtdC5INCQ0LvQtdC60YHQsNC90LTRgNC+0LI=?= <aladex@gmail.com>
Date: Fri, 11 Dec 2026 16:05:29 +0100
X-Gm-Features: Aa3M54qqr-qVJAT9ot4b9_WlQYraoCaBvE69CfD5FpA5M8CVTYZxvHYdn68Yw7I
Message-ID: <CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2
 volume ring work
To: Takashi Iwai <tiwai@suse.de>
Cc: tiwai@suse.com, perex@perex.cz, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026, Takashi Iwai wrote:
> If that improves the usability, it's acceptable.
> But, the lack of dB info without TLV is awful for user-space, no? How
> can user-space adjust the volume properly for a certain level?

Hi Takashi,

Thanks for looking at this. You're right about the cost: without the
TLV, user space can only set a percentage, not a given dB level.

I left it out because this device has its own volume display, which
shows the position on the Windows volume scale. Without the TLV,
PipeWire and PulseAudio map their volume linearly to the control, so
50% on the desktop is 50 on the device, as on Windows. With a correct
TLV they use their own cubic curve: 50% on the desktop becomes -18 dB,
which the device shows as 30, and turning the ring to 50 gives 67% on
the desktop. The audio level would be right, but to the user the two
would look out of sync.

For this device I think matching numbers matter more than dB info, and
they would work out of the box. Would you accept it without the TLV,
with this explained in the commit message? If you still prefer to have
it, I can add a DB_RANGE TLV for the table and try to solve the display
mismatch in PipeWire instead.

Thanks,
Andrei
