Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008283;
	b=BU8Q6Aq/TJpkmQGj/PYcPhJY55RgfCsY3nPQEItrrr7I82D/6egb5ipzJ0/0OX2uB3Uy
	 y0oKfZ8rYqq2yZRSz/Ao/1ejOLALz7MQbvzds2tdAhZ9cRt6f6Acyv3GkT8seKxHNGCyX
	 qMJrtMasFNiFJQ6ayaRcENOZBx8BDkIzIWpML8HrD9HcZ2CghxdcuuCE9WabWyyYQ/3il
	 T+i2uw7UyEZcUeVCDukUwHv/hcM6+ngQ5IgYgWGpO/h+T2CQYejvlq5TILcGeUbzOs2fO
	 bGwbJehsXFjxRuZiFlkNf3wOFnwxF6p3AnI9GBnODXHLdlDvq+dPy8+U8nofZYgDjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Disposition-Notification-To:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=XI9RSL5EBHmrdOM+rHSKAvQONy3YQlc6X2604SLH4ms=;
	b=NwmlNHjVKBSxla2xrQuBa0oPzP39qR9A6yA7do9vwjc+/6idS6EXhb/N6IY08bi2f/6Z
	 g1099Wnh3QuyqN8AFewMwihMvJyIIMR7GizsE338UOnX51Lx0zyHtucSqWWsRBTGTl4fM
	 4IlHg2gU1OcHuZIE9a5T4O2Z4gnk0PFpQJKd7grJfO9Yzk3sb1FqjxJjKf8Lf6937uO4y
	 6pmzDLoSOXVXFaZCRGPfRhXLcADxS17wsfGXVgaa44hLwseo9ROARAXTTe99redrwKTBQ
	 q4rlfzaRKWFzl5+/c/uKwIdXNbJflmwupxzgqF2V5b2HBNzZNZrOFb/cRPOvX9fD8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfdLt499;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D29606A331
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 16:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D29606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfdLt499
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so106857e87.3
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 08:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008282; x=1797613082; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:cc:to:from
         :subject:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XI9RSL5EBHmrdOM+rHSKAvQONy3YQlc6X2604SLH4ms=;
        b=TfdLt4996Tw44+Q5G8FlVGutCXIf5zEmFu/98i0P4nEDBvROA0c5IKSyHJmuJdgxKE
         bKFEmpaZRa0EpZ0RrxR9C9K9b85UxmIUE03h0I1+7MIH04iQld/8xS3gUQiGkQzA14b6
         HY4GwbhdtRtnLD38pFbtiAFKkNBuXVyr28vn1fZdzNSoVO9X0O5Y0neiGaM1ohnXp0M0
         esp3uYbNdXc1seyl9qAn+0Lyc3gAKArg7BNEbcxuC7CQX3l+CAzXmjr91Tx5YYOC7EFd
         gdD0lR8/olFRxbraK2A49mdpS/ccuctV9+sdS3rfbgzds1I6POiwyEArrUsuUuvC8edY
         zDig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008282; x=1797613082;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:cc:to:from
         :subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XI9RSL5EBHmrdOM+rHSKAvQONy3YQlc6X2604SLH4ms=;
        b=zsBjlJ3eW5AyPgw21lzVgnvDdgwIP7Jt7SGIRoOMeJO8HtbgdLZT1+UH2luWK1b2PH
         +OzS44Iq9u1b5aVvPfWGC8isC7eRZTyImdYqXc5fxMhgNpn8XpMktxZdP5Dxg5rPfe0N
         6feG3P87Bi7+fX8ZGvaY/A3ukZyONIw0oKMQCbglNrMnOch0pQXpUy0FjrNZ7LQGMIxa
         ++ThQFiIt+DzGWz+yguz/9nyROrhesaOMxUM8eNyZw1r8fwdwJdHSODcfoH8CwypeBAr
         kDf2o1TsrBVxPUJjU1LWltCN+bWwyGrA5HeDRwNFSiPkJMzjncGDwJATM0HUIcPsuWuM
         DUmA==
X-Forwarded-Encrypted: i=1; AL+hErEfa5l5NkENs1a0alvB/D2zNGysX08sCFlqhpT5nR8qDFHmkn20zB2uOSAWgUdhKh+rwz3J85KHEj0eoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFA0P1z7VTlo5Rq4LkRvkflKbm+R3nj5skVITKIIr2UgSpwirK0
	wP2+3SKr44nuGJohom8CKCeH6GVLW3FjO/Ysg/tsuSIS/HR3pXNl7Pcgwc6Qww==
X-Gm-Gg: AZFdTZeD8VWLGApRvqLKiHUYUmVAV3T1v0pct4wqzmlXNx+vnaI4LsOtgFwdcsFncC5
	5LMkis+ZjHrzGZ0xNODXPa+UqyiHu4xZpfz9wCce+nH7IVVkqusOI9Lt5lcJsDXjUWmBtzNLFov
	oq0SSvu4rdjxjaKaLDLbWvzVX/o6G7mWAIWQPqKdKhWhvEnDRju8RWwOcp2XFAxeBsH7ndEDZtR
	OVq/QeAwi0J9JFJXwVPHM3PrBmcpflpbRaSL7jA7nEn29RSEiM57/ExAbQf8ENGfn9f0mUrxzCE
	j4JU52zHzwNdIom171sXCrUzKZvXk+eqLRFe+rZwofzlNlCfMYz/5LWiNDUGpYRdjtHg464VS0f
	GuBD3PK9MYYi/pi8wxU/hpXJH5jOrViN38NqPgSags1PIA9jh1Ini9oUb+2iCBc+jI5f8Daic4a
	v3HJU68wQwYOyuCDs/AhM1Wv7PvWUeDKljNv8Q6ml5yEjPh2Nl4X2vyyv7qRIsVm8XvlCqIWF7x
	2SuMpImmJK6+qnnOG/zGbKr4qVPHJENSViDF5HYOOasY0bvgQwhOY89x2b+lmj8cKSPjxakrs+t
	kZfLxMsPuanBZ7hnIvphZ/cUeEJFOsLhtVO736+e5IDBvlB3xLJXA/b3cBF1k27kjfpBx1C+9YT
	TVGA3af/UT7o7PQ==
X-Received: by 2002:a05:6512:224d:b0:5bf:a48b:7827 with SMTP id 2adb3069b0e04-5c5125039d8mr4683e87.2.1797008281350;
        Fri, 11 Dec 2026 08:58:01 -0800 (PST)
Received: from [192.168.1.239] (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a2004asm650127e87.37.2026.12.11.08.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:58:01 -0800 (PST)
Message-ID: <f14e3330c941a78ca5046bb91977a038446a9196.camel@gmail.com>
Subject: Re: [PATCH 00/44] hid-pidff fixes, new devices and refactor
From: Tomasz =?UTF-8?Q?Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: oleg@makarenk.ooo, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yfzhang23@stu.pku.edu.cn, me@cherr.cc, 
	info@w-valzelli.dev, alessandroturnaturi@libero.it, lemon.xah@gmail.com
Date: Fri, 11 Dec 2026 17:57:54 +0100
In-Reply-To: <289n8p77-n648-3988-0s7n-01n3749sr2p7@xreary.bet>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
	 <289n8p77-n648-3988-0s7n-01n3749sr2p7@xreary.bet>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 17:49 +0100, Jiri Kosina wrote:
> On Fri, 11 Dec 2026, Tomasz Paku=C5=82a wrote:
>=20
> > Let me first apologize for the size of the series, but half of it is ju=
st
> > code refactoring without changes to logic. I split code refactors into
> > separate function-by-function commits so it's easier to follow and spot=
 any
> > possible issues, though after testing, there shouldn't be any.
>=20
> It'd indeed make it easier if this wasn't such a huge code dump, but in=
=20
> this case specifically, you are the maintainer of this, so I could have=
=20
> just pulled this via your (potential) tree, and also, given all the=20
> incoming LLM-generated patchfloods left and right, this is a drop in the=
=20
> ocean.
>=20
> Applied, thanks.

Thank you, but I'm a bit surprised. Sashiko discovered quite a few
issues which I'll have to address. I honestly got a bit carried away
with reordering the patches and created some uncompilable commits (at
least not with -Werror).

I'm now looking at running sashiko locally to catch these mistakes
earlier. Sorry for the trouble (like always).
