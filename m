Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283228;
	b=yca2hestbpuddm/lfW91T+IKIE7ZoAYpJitcYo/MlgyfWky1XuwmxbuTu8HOjAjNntWA
	 D2BvSL+ysDTMZOMSe37KMjXGgOD3a6WzSJv//KpW9hpNiXboWECTYFs9NEXPIpUTZPkVo
	 kmpBLm6chUO5TajBhlAdq9bIKwJXh2YmFJQBAz5jYppVseE3Dg3IZhPseZLyv0uhdLNZf
	 +w1T+IMx5sLra6jL1MUsRZWkP8eBWVQibnJ5N7pgSFeBM3IrKVLiqDg8DjpEgEonqNfJh
	 NWRFaUn8cGKA56GjXbLudZwV00M7zMSQClepX+mkOai3boBhM3iYFnU819BHCigiqPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
	b=Rrtl9qpfVBj2Oah73MtPZYk/MVMniDKwl/hDyM5eGEJ8q+rVfaAB1PMQYyCFiBJ+rPeK
	 c6tNjR1Sy7FWcaL/bt1JXknO4GNCZX39b3QYeu8sVezY7IPY3l2d4a1z9l8qXySxYGPY5
	 aKnEHkEHqwGWhmXJpa8lPT+8EjcZ5klh8xsSiFI+vZb+9eoyvW6nj05n96Etunt+elNBR
	 S9ng+OpZ/wNtOkk2QGauXDCSPek+2Kr8XCxUX2P1Jk3ok+UVI/F4S1V2vTuS2ZWfTwVAZ
	 xdyzWOp6Ui0mwTdYN8Yhs6w8Y0snI2oLU90wPBSLnAFTdXekEoRX8IOg3O0YpBQEYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p34jhqpg;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B075606A31F
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B075606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p34jhqpg
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so1608809eec.1
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 13:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283227; x=1797888027; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
        b=p34jhqpgV/UcEA8wbS5dnq2uzrcNB4qbbA4kSwLUBfAdOhVf9qD5dv3EP7BaV3SwtG
         p4ki6PWM3Xpqqlmzs/AsYUrcMzXAySLTlj+L4SGKU20gLJehcUxEwMw5ScGxjBIknl2r
         F294QrN+BIv21OgeMjNHuADDcje+t0KY0Ph2sRLiP5AwFa9mp2UOswwkM3EH7ej8Uk6w
         /iwpNT5NqERTokZvIsvapkq7b2zTcqGZhT+/Hjfg6WOMPy9RNyZkwRSTOzEE+T2j3w+D
         h3vH78Le4A+VSvyeZp/K0Rv/hcnm7i6N6Xad1i4n5P4+qeuyQcLybhWnai74U5u1aO7Y
         BFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283227; x=1797888027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
        b=XcIwdB5cZwj60uOMrWBEP1thxAunlQv2VN9OnAu+6g2Vfhwp3Ea8S6tMor80jBAx0c
         AXtCc2gSqz7vW/3rye356GhzDxiU6AZ69dWhyVwA/QerZqQSvZpbaOBGYvoz3thG83mm
         vDUOPhc5n8xRx41x7FUVkoFnHsLzY6PVyJ3qC1yZRytQo2X+3wrCE8BpR2U0y0QLh+nZ
         tTZ+DI/lPPC54Z0w0sQBGHka6nj7DjXKx9Ey9doXzoWP7paPx25is5dr9pMFUk+4AQba
         98/0dvC7Q/kJD3PO/MRM3bx9R06wb4VzXuBeKBfOSzU8ghOncBDD/coe2ExqamGihU+S
         nqbw==
X-Forwarded-Encrypted: i=1; AL+hErGIFSZLyQrPU6dq+80o4UfRTK66E8g+QBJ5ZLWg5t1EQFplVCSY87bzbRT3U4ivfFc/JJt05ebLiskdpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJtoYRBzPBOsC/eMBJcD3QemY98c1MMxFaHQOm2I8mT5KNQ8Bh
	JyQIw3jMHyFaknzQKFNuEW/ICtct6YDELubw6l+F7UrtfZXIJEIqd9HH
X-Gm-Gg: AZFdTZdLdtNpne7rBadrezfrj90/EEQf745kFknjS9sBZYXqWtrz1NMYwuzxE+kCIZz
	L6kN0WsN12kpycZFuKXu4koJ2+ZWPw7oyovPX+BPIyc22iDiylpcQm2RtZYrFpzNQy5vwvORS+p
	gSud/yZ61fxbmnGrTTSnuafGYxt6dut53qhGcidUiXp6/gBDEEEZyTkZt9KgKY/xufCxOmpSPr4
	qydNopm3PgavqlsxDX6Oko7oWc70/RZEB5RxIj4L0n0t8IqVaXnq0qsUhD774ssvk25LadR081U
	9nuHIX4a3wXudOZcwwgdGcI9d4GHb7otrYpH2INeAppg21ccQ+wOFGqvKYBDWKeLlZic6vISE1Q
	ayRVc5JvjhV1N+7y7JLbhl/XksyUkbCd/tHmbYidOQUIJejxQBMONLBgcCgjhQ5z3diqKee6z6d
	GUbHKzNmHgZD98TvQeb2VNBSF41aVTsnSxozafaMf6D5LTkI+7UjBHOroVMjx0m0UjMf1C/d3Jo
	VbzrjNrt1cR8RWL31uSed+j7uBP8Gwg/ueyQHIOowPNyNEHzL5qLWXvlZPM6Rq/TkIwYKU+6Uh4
	nrpJs6qtIajlfiRgQCYRCi24lDfXSqUG5Ak9tdb3wLS40b+iGiAZvu6TYZEu3lfr2VAbBD2yWkj
	YsGpjq5slhea6U9lv
X-Received: by 2002:a05:7301:9c95:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389fc963a0bmr7648412eec.28.1797283227352;
        Mon, 14 Dec 2026 13:20:27 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e2be:b9fa:5707:e0df])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30802649eec.28.2026.12.14.13.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:26 -0800 (PST)
Date: Mon, 14 Dec 2026 13:20:24 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: Peter Hutterer <peter.hutterer@who-t.net>, 
	Siarhei Vishniakou <svv@google.com>, Benjamin Tissoires <bentiss@kernel.org>, 
	Ping Cheng <ping.cheng@wacom.com>, Jason Gerecke <jason.gerecke@wacom.com>, 
	Jason Gerecke <killertofu@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
Message-ID: <ayBdgcZ2RfempRQ3@google.com>
References: <20261126024337.4168845-1-svv@google.com>
 <20261126024337.4168845-2-svv@google.com>
 <awfJCmpYAxF5uUfm@google.com>
 <aw-3US5YGXayXGbj@frog>
 <9s067623-nn3o-2ror-10o3-9s1q50nooooo@xreary.bet>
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
Content-Disposition: inline
In-Reply-To: <9s067623-nn3o-2ror-10o3-9s1q50nooooo@xreary.bet>

On Mon, Dec 14, 2026 at 09:38:15PM +0100, Jiri Kosina wrote:
> On Wed, 2 Dec 2026, Peter Hutterer wrote:
> 
> > Either way, not sure we can do much about this. This patch is
> > Acked-by: Peter Hutterer <peter.hutterer@who-t.net>
> 
> Dmitry,
> 
> can you please Ack it as well if you're OK with me taking it through 
> hid.git with the rest of the series?

Yes, sure.

Acked-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Thanks.

-- 
Dmitry
