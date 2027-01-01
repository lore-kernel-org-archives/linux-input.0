Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786516;
	b=QY/hxt6p/IDpDnA1s5FMjQSQyKhjDr7EJIVfmL57OEHdMsMYUPnRFiB+b3lsK/7t+u3R
	 0CiMssD6yzQWDljTxtL4idN7K3psDL9JKLymjV6SLlQ8+KcKJQVg8+KFuX10bcBQNxD2F
	 wOYp+n/SEs2gQGlXHaL2T0FZnPa3aM0jY9lBcxRJt5BFevSEd2cOl5+abTlZOhkAvYP5f
	 UPMYhGlv4e5UnV+weAz/o6p6hP/icmWKHBi1PCMg9SBYAWeCRT72OqM+JHi1sLpJhScYH
	 bgarV2digaIfiaMEBkwqxLm2EnUUj1AJq8+FhdrKMEbRi4L1Eetv57HJAOgSsH5Ng+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=s4mH+2ih0EBPv0KANslb0y1F5glYWU6oOuN58DdIEBs=;
	b=vEH5VSXKMPrfP7ptWoXYoiHY2vnT2aK6363BlfuQ87PFnKx5ZH+LyL0dqWQoFnOvyOhr
	 EyJsKCuufcutnlEnaPtEaqlZSqGTD743jmUujqan11R8FsitKTMTQPY9JAZIMtCF/USYH
	 084ZHZUeT+9tfB6VY+MkzYu5YVl/MQZGGLb4b0aWIEb6sH779DNKAgJ/WTxKO33CYWRJ8
	 js+GYiO8XlsPj2Vxt8ewVsaovpBN8L3aI505DdXRAqRyIsZo00r9k1GYnZPiz60IL+skQ
	 PUKlz9JbKJYLAAAYbn9nDmsn7MG7TJn9x+m9FPsMcZE4Wtm9QxL3rWcFzvJUeWVHRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3776rnp;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6602B606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 06:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6602B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3776rnp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so20146545eec.0
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 22:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798786515; x=1799391315; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4mH+2ih0EBPv0KANslb0y1F5glYWU6oOuN58DdIEBs=;
        b=m3776rnp2KnDAzJ3wwgClegZe4Ms9KDFhtSPcm0Z646E1CHBslgVnhPQLJQHQeToqR
         M9Iu/MQV2f8nS9jlchql0PLnUY3wOolSnAtvPFzInSxplrn+pNNeqWWnC87whivmWQHz
         OE+d0auuU+ogrw5XQ4EZKne4QLh+z8CmakwSkW7/5xNVBnCjQfbnD+67jR4PfovkcpWz
         LWZts/RLU3ctgd+oA8J2tGWYEe/411OgaN8CbuxR5xiY50Hx6HTXQ20IZObMku5BuAyP
         NA/ScmGku82dgiCbaNYvqEjQOywLPxle6Ozy13HciI4iIewLzYe0yNPf+URWEzgybtGP
         Jeyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798786515; x=1799391315;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s4mH+2ih0EBPv0KANslb0y1F5glYWU6oOuN58DdIEBs=;
        b=bHK8nq+H4oPU/DJFYDK6+/6aWindee8vURwPuAOxSd1dXoMBiQHV200+sJNaHZpRHG
         QpLBBYqNJEzSGF1fiob98AZSEPcdPuQprRWiozTdHqf15cYZfnv9q0WtNya59nqacsgw
         bmP9MQY5MEBJl5eyFZbDdXRfS+ru/5CYWxOGlRZx7ptNXkBtbCVMwq85gJ0fDRhqXsqk
         em2P5ITjVYpFWBoLDP+W/c9c/fwrWJ61MQMS63DCytWs6RlyeKhV9gK3D4bOuYqGeXlm
         ocr8jd5ItMOl/vUApsJ+aggeEDsSehaDuEirg16WRuWtAOLcPlktsi3dS2QzKvKghvzI
         sM1w==
X-Gm-Message-State: AB4q+uGr4L9r6krFEqOOYba+1Zc2e8Po0BhHtf0kujb+6IIUOK9T7uxQ
	S/nGRbgmP6y9ZYOUIBReBSDSztMnSNx/uIhq8Dyu9ek0dIE/i7Y8vqcc
X-Gm-Gg: AZFdTZdiovNStPe4/BsHg8dHOOkYgU9HB9QtFiOq9AEMWhHXi8QT2Mni75gqXX9Iou0
	cPri/RbxnLtBey1CT1u6Y/3YXS0LJecbrXR/ztTDk+2foLni77EHo8x5kSR47oiymvo3At/0GS2
	Zhdkd756w0EOMeU1QfEjZU5al1OWrPQOC9wtLqkLlm4OsDeFoxJ8zgykFqqq6fU5Gf3kNyrsgkQ
	ldmC6j4ORmTb57/GKsiueyItFhXkoUCsaeOnV5rlHhLh0FMx6/J9TNWFK1Hs40Y3OiN6N1y+bie
	3TvXjhzZDBbkOFh5k2MNwKTVzdr/Xed+MI6E6+86/51XJUhL2x2PAkMtoe5mY2vtO34lykr2Y8O
	QhLP36PR2wvIRmEZavryVfu4aMFC0TDoBTw+ATAxmXRiOeyfhiUqUiA4v1J8RE6LvzSOknIMFL3
	kQ9O1+VS8FkVXXT8fiYEdWSiBfwgRVXgZzErwaxjwtnhYb4SF9L6JAwupYDZWxWIpeEeN8fS1F0
	5sAWLZispqu0Zxl5kpVoDQjraXWXhBhTqwKje1/kc1EE2dKxSf0ybME23K+55LcZpLvyDvAfqPJ
	O4gg0Cfxd+AKN8PYxv30Ew4odn1WC92s5Kc5Zk7jg7RE5tLT5gR9TJqxBrUYsEZtH7cN1j9ywFx
	35Nh7UZJazvoeagQ=
X-Received: by 2002:a05:7300:fd13:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38b27a91a5cmr48925509eec.32.1798786515430;
        Thu, 31 Dec 2026 22:55:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1b41:9285:a955:108a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm76822448eec.27.2026.12.31.22.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:55:14 -0800 (PST)
Date: Thu, 31 Dec 2026 22:55:14 -0800
Message-ID: <fc41db3e6f8c500bfb72379fef5e91e0@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Julien Barbot <julien.barbot@gmail.com>
Cc: linux-input@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] Input: xpad - add support for SCUF Valor Wired Controller
In-Reply-To: <CAMGdRhH8e9T6JyFEGYOtopsn59fmEcYtVWEaWoqeLuzmFmwONg@mail.gmail.com>
References: <20261231170206.3133-1-julien.barbot@gmail.com> <sashiko-outbox-294107@kernel.org> <CAMGdRhH8e9T6JyFEGYOtopsn59fmEcYtVWEaWoqeLuzmFmwONg@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Julien,

On Thu, Dec 31, 2026 at 07:06:37PM +0100, Julien Barbot wrote:
> > Should 0x1b1c:0x3a35 also get USB_QUIRK_RESET_RESUME so it recovers across
> > suspend/resume?
>
> Do you prefer to have it in the usb driver or in xpad ?
> I would prefer in xpad. It would be a new flag for this specific
> controller (or other controllers with the same problems), that adds
> USB_QUIRK_RESET_RESUME, to the quirks field.
>
> Tell me what you prefer.

I applied your xpad patch.

As for USB_QUIRK_RESET_RESUME, drivers/usb/core/quirks.c is the right
place for it. It is a device-level USB quirk, and keeping it in USB core
means it covers the whole device regardless of which driver binds to it.
xpad only sets it for XTYPE_XBOX360W because there are too many vendors
of wireless 360 receivers to duplicate that whole list in USB core.

Thanks.

-- 
Dmitry
