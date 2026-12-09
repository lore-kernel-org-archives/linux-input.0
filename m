Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820627;
	b=4AJAeChb79/8JadvmKP8xMdNcKxl/BA0Q4Gc9kqFMNGLrrVG+kDYGAnj94O8/qQ0Be8r
	 YYUUNO7IdEYQn2NQCvtyMsUxUSswz/vKCakPueXp6pXZERqVV5ex9I/gOlw5lZZaRYOmM
	 s8Vq72WAS4uMTHYA7U9DKiKpLeLUhUwjMmpvIOsAT6JmkLleCUxDfaeRKxSnG2TP4qmM/
	 /Gk/IeuIzbq8ACNxyWH0fOnAPt7a0VBksw1+m+eUCHz0EhMT4/9PCD8xHTyLXAUXRkgsA
	 PymdJMIVfllGtYk+LGZ1aoduOHatKWerWQk7mACpcLxFIZwdliL437zB1hAYNgUZXNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
	b=0Sz9I4S8SKoQ4JDBEvwLBsU5y8XErQQHMdZJgyx4q8OlgRnADJ1oysJDAK9JiM+eVtUO
	 2mxEnJMaouXQ3CznCjiTG1iEitWukQkhwlvlmT9eCj4YKVvFTLi3kkZUaYLd1nh0jBYvw
	 KB3yPeV9zQ2jWgXQ7LQ3uK7PRWnVXdR57/z2G3tzc4I0UtnR12nqmgLv240w8neA3+6t8
	 267r6TaMHkjC3cazkt31tusxLXZUVj3nN/54e6IwrIRxWBXVzO/P2uBx9jMQUdrVvbWEy
	 b71hnlPgCYp8LYgzGjomV6T3WmtkpgeDWc/XpkEp0Ay5i/a8uirv8xZaKoO4XQ8ln4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3IqWswB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E985606A336
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 12:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E985606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3IqWswB
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0dba37a7fso7828417b3.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 04:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820625; cv=none;
        d=google.com; s=arc-20260327;
        b=PgfWA5gSbYx4RJVYo8bhDp5oMr4+S/KuG1YvClwEKikAV2xPlzWqNZNgbjpdFQr0Nr
         3lFhiNBf63CD1bJguUPqI1UWWlXcAtesQi6Pm0L9dL369zzpAldMG2GXAOsTNe8twzG9
         NUn83BRz/pHMCbk7HXib7IkUR1J/buYR6GXkQhFew2hdPplrkwFaG1q/rQCLlHJLpH2X
         uMWh5v8Ms6uwfjEXEpqDCbd5QAxDXQpEctzPcZrNFc6Q/pW1WowSnTZ1+Dcl7GPjr81k
         plGdJqV4vvX7Y3/1bidXakX9D8T/p+IFL1Pqi43I3QgsuTzMBdxtGVEDFxWwqmLbesKn
         f6hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        fh=+i8IqTxgFZY58Z1xPtMQAJejWERjT2+HggU+vAFOgE4=;
        b=McmbWdl5gLQeaox4PQUH0uukhwQnYyeTamwKLf/XCV3L5yiuxRigOHa7UOCuaznBQn
         Actw7WDf5YlX87okBvKkDLT/lihnBfxC2X1MHQmLQcfQ1i8AYVoT7Dry6wHT6iC6qyv9
         7u3dU2afHZBPA0PjdjyAuRXop+F+vq9VtVMKCkv7eJLg+DGBTntZztNS/HwkhkiMmGFI
         cF1b2bSnZnDo/lByzaf57NY4KSRmEacCQwx3uaFAma436GUqF3HrnVsK+XFz8qiJNrj+
         nM4r6w3lWwVm0BL6wrm1nI9/Le3+eGpXOdThdk5H8nX0RUEfeCSsdBPKHAf+laJ4Se97
         en2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820625; x=1797425425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=T3IqWswBkSrvih/SLAJGcaqcopSkiMWz4xZJaXfxAwiplE5XfV3C4vwwWbbZkQd3Oo
         z5u1Wzc4du+OAxFud/l9BVn8gwb4U0oX8qNo+3jTQxv4lQtLNM/paXoigXK5yN568Hny
         Q+3rbuWdl0iLURjvlmA5vTVXYjoIxYMsxGPx2crpjg85GQ37cmVSiSwy7+zH9fXYmuNR
         e9DoPHc9ssffNXVk/2P/Wm/RBlI/XlZtOVHj8KhtI3aC/GMpgG6e3BgTFXIyT3C2NaIm
         Q8RRbUQ7oG3BT/1T7LdlJ0agVuWb6js+QQ1o1hlJmZDzgA1gP4t0YYkS8rdPhM2Fe9Eb
         wnpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820625; x=1797425425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=LUpW2QcdWt+aH19X/FryVi/kAy/YRg2L+hHcYzvYfxvi3wykxLpFoewDadbKDC2Ian
         Ki0amf84fjCx+yAL60D0GFgr8POkIUsnIwGWTVOeZPra+gEdnkvxU2khBCBDVBdkmoDH
         bXaW6vRnuAc1ZI3R5JwD1DxywswjZ/MlqVeFQAUS1hZJE+8IkFY/fZg0NPL/HWYVNoQ+
         Ifs+VEJ0YPnlD9jF+bbVctIvYpCIW72IWCRL4J++GqcyUa/tM993XQ4wWowVkXYttfjI
         Ed9lXwlG0YJ0GKXMHadoFl2qdeElGLvTDvBMV6fHhpG1AD0qOFtjAVJTTK3pfY7bAWN6
         oaZA==
X-Forwarded-Encrypted: i=1; AL+hErFq5Ho+eH7BufLpok1yUs2ASqlsal088EPa/McAe1sOhSPUO1AKCnAZ2dYMOm5ykTPNpWdiDZugKyLpLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8lsWxG36Qa8B4kJJj8JV+jmWuYYePh0GBsVHMIdJaK/i//G6nM
	XtGRD0rcN+Tu+M1Md43CHSfKm6uesfmx3ChenrBN+skAlRsqt7jaRrxEhkwAswGfSm2gChDMFT8
	hcnUmoVkWoGUPt9EuSiGdngoQ7xFYYpo=
X-Gm-Gg: AZFdTZfMl2sDmw/bU6mX7/cJoH6wmI4pn20/2JHZD7w/hwqFkhtG/mjiRkYv7kbHiXQ
	0xJFEN7jnHeGse6JqL0PZULFSLANGvzlKIo9EBEoM++nGrE+B6uR1tu+AQhSGfm/mnNSrWIR2+i
	PiLgWsU3hOIcqVhxeD3efPgYO5MnofnQ/DvDGfql4pJxuLasYyGlD0rIZ9kx24pDtLmK7+Y2LhV
	gj+ukZ2K8wS4pIrtzx7gdxN0zd1e6bnshd28eDsIX5ooPNRmW4FrMrf8GHBfajOGXcHvziFp7WJ
	sD9djKh1VioHQALneK4FulIAY5X7I5UDW5OnZT9bd0+ZRsWCYNuGLBX2FiYHK4XY+1EMtmXtMZ1
	TpwPJUU0DSi7sIS/RAg4m8JAb70UEJor7eyN/rHPFaM/dVct8bNjtzic+bM+VGBOxd/Fppo/pcg
	5h4X21jHD53EnfahcD1TpFwHEHQ4+v+hL4cm1TwZXQ+p1xlvEbAWROZHlGLi22ZGjXByxBKzhpz
	Pnh/RSuWu3zrKw=
X-Received: by 2002:a05:690c:c50d:b0:8a9:e801:231c with SMTP id
 00721157ae682-8b735a55821mr8169117b3.20.1796820625450; Wed, 09 Dec 2026
 04:50:25 -0800 (PST)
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
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud> <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
 <20261208-endorse-bazooka-046a83f79a0b@spud>
In-Reply-To: <20261208-endorse-bazooka-046a83f79a0b@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:50:14 +1100
X-Gm-Features: Aa3M54qm0yJiOdqSzbxrd4o7rZZ5MSXn1k442XBuY6On01KjREOYhSP34dLKQ_0
Message-ID: <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor, Krzysztof and Rob,

On Wed, Dec 9, 2026 at 7:28=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> > Their current lineup pairs less performant SoCs with the "cheap"
> > (non-STM) trackpad and more performant SoCs with the haptic (STM)
> > trackpad for business reasons, but this is just a heuristic and not
> > reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> > with Rob [2].
>
> Yeah, I figured it was going to be something like that.
>
> This patch seems fine, but I would like the country code default moved
> in here I think.

In v5 and all previous versions, it used to be in here. It was then
moved because a "HID country code" could apply to any device, not just
this.

As I noted in my reply on Patch 1 [1], Rob and Krzysztof previously
indicated to me that the country code may be better suited to a
generic schema.  Could you please discuss amongst yourselves and let
me know which is preferred for v7?

[1] https://lore.kernel.org/asahi/20261207-b4-apple-mtp-keyboard-v6-0-5981a=
5a9700d@gmail.com/T/#mb42ee4fc79beaa9aa176248407d4418929212402

Thanks,
Michael
