Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004598;
	b=xmQKx1c6Ik2bRCKfEarAkJtBI8QPDSyK4NC1y5IpAVOA+2pe7nLkguZ+MncdfzzNGCvm
	 wevLdDLK+R8mc9yb7zXl4B/+fTFhq61WK1YLOhxr2r/AoSfMTT89rypK2CyyNyXBZpFSU
	 GtYsQfLYhBFZUSeoo3mLb/wcLjyuEelQuSUFRdwRks47VF7VFvRX1BzySv3vQNrMSUXmn
	 qSytCvLx0IRiWLFgGKy6sLPfZHRQQNUnS1E5mZJGy6OaY0ZrBu1jMFNYF47ggaptRktEW
	 5YdRP8ICB8Ii5tzR5fjfl86PQvb2tHDLnEKXtcpZWbmDZMX3tDvi0kFCSGTUfLT6buA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
	b=sXY33l2gFqOKeYW6T3aKptEcllEJM8FkHIBvxaAzU4OLmmCJ7gBDhhdY1dH+cDPitarp
	 AQMjsyu6UIn3dFXQWWM1avtwUTo3314YgWODix/zzrzVbBURW5eZAZaEXJORiCAkIFb8R
	 6MYssSmdEbqZoycs6ubKMFATAd6Z/f/bRLSqlmkVpfmrzMX11ko/lnDiGLVp2KPBF6VoL
	 HEN8yfMFDiZpV6U1tY25eqbosL10uscqr375TbNeCWCgQ6x/XGqip6jfG7S2ZPVmf5tPs
	 GMjEErOFcRZq92I0XO3xUoDf226V9Gn1ueHp7tV1fyzi7Wdbyy8sTztWzJ8if/d18wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYysJ1ZD;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA24A606A33B
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 05:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA24A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYysJ1ZD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d01d7e090so883983eec.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 21:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004597; x=1798609397; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
        b=GYysJ1ZDJtIZBp3ciIouhP7xaf4eRAbuwLmVpSMalns0nvBBibKMQloCA6Pos9HaFA
         TPPzTBQx38oygd+hAFzNTi0TREK23nP9chz3o3beLd92kc9S3P4nDXkvA2lNva1NK7H8
         oONpJD4L/bN7N21v8mFKkUWHCjXiDHsSDPGHlkPZkK7HSIPyewuc6RhFLmHdntd334m5
         VeXRMjsIb1UEx++OytuUL4hUZQ32S9Ore4nAYx6QPGr9HLwYNXsEdrNkPbLmMswTwH+S
         xGYD023xoNj49Zi9zlQ8yuxddn6q2FoctLyhjlJ+N5o3K1zPPgU5cIDXy0f4LU7fLauz
         TKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004597; x=1798609397;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
        b=uOxXJqj0+/vzsjF+zQSuySBPXXKlwEpxQ7bOwuxG9y/y7UdNecrE/C3yps7TaV637v
         TsniW0NvWa+b6gBAU1h6FEwRa3T02s67JJjAYXBvvznjnjsiVKDxnGcNG5luvLKtP7u9
         R8IikPzJmrOGiiX3wgVqItPgxPF1YlsMB2n21bbC+lKSfZSgrFStFTyEoF4Nalh7jcT2
         rrglwXwnZRVGN9r46iw2p0uSSdXqp4T2ANRHdpRIwwT1ojxHY6DVI+idb/qJWq04GnFB
         MG8A8UwR6RPAY1KHRgHu4t5FeYiJHOrVjHNh0MsXVgtwChyXPeFVr8Mu5QMmo+mK1qWC
         S+4Q==
X-Forwarded-Encrypted: i=1; AL+hErGRlEVQMiIqzy1uwx6v06yEZdjQjn1EcUbxUYru0cDCzjMxFVy7Xx0IUePyM9dGAVMF+/AdhuLvjVY9mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMvh9ThPZ1Gju4q3Rl8ESHBQnVNeLFELIxnS2qct7A+g/fCYLD
	dmzgsKQjmW3o70Av/5e00/6XvD8hWR3jP/GSiVZWy0aC3kNt8I1GSYVi
X-Gm-Gg: AZFdTZd0IkTeFJaTjgUtwJhYeTVXJ9Tvm8bA3Pf+od2KYq5FGqBdGRN7bx5eBqtK24l
	fi/2NzxAMs/97I3uJtensHB1lNofn76Q6PvEyp34+PxFAuLBTd/na8F0V28InEXKdT12mDBYm+z
	HI0hgDjHdrWvsogjwKpPsTpCL2jmAI4ytWyqMoerZ05wZAYvfDdDakAUStHdnaM0t40bEDGqn7i
	IbrF1sVciyGTJuwm8urpgObVIULQlSm/C7A3VhdLDztw9hisTzLW1WcVYYhhx6qlJuK9/i8KcBb
	XVHnqSV8BWoPMrTjvniLy5PZ7Wd6LwNpjW2D7m6lasUyynHKAaeJRgwTdZ8lBjQsrcOl3b0kAsJ
	chytsLwBv/28+CV/N+rfPiA4oRza8dS9nnf/kJKzQhT8rMdvJedOYfxaq2DhLZkQ9nFPizCITh4
	4q85uSj25GbrQTelsUyTNkO+4+xEgnsb2Nw3vJhlIodDYK9+6tnGXdvJ1UoYzuEaIg6ruf7WaYj
	OAVximlpJbzxoQkQscNFArak+xmzLnGDSgkuXhKNOKaDObIJXJS9NAODVA64xLM7EuEZTAcxtpq
	ZQzNT3V9FjbDjfGb75UAv2qG91lfV1/QgC90sXA13hgJR+9QTiGdh3OgNqEh1S0YDQMA3YjW5GB
	sc+w3VoI96DQcxYg=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr6821745eec.6.1798004596818;
        Tue, 22 Dec 2026 21:43:16 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm38946387eec.14.2026.12.22.21.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:16 -0800 (PST)
Date: Tue, 22 Dec 2026 21:43:15 -0800
Message-ID: <83d298ee0bafee27cfac2ba0d4d513cf@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Mizuno Miotsuki <founder@crepuse.com>
Cc: Icenowy Zheng <uwu@icenowy.me>,
	icenowy@aosc.io,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 RESEND 0/3] Add Nsiway NS2009 resistive touchscreen support
In-Reply-To: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
References: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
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

Hi Miotsuki,

On Wed, Dec 02, 2026 at 09:45:21PM +0000, Mizuno Miotsuki via B4 Relay wrote:
> TSC2007 reuse was investigated, but polling and raw-contact handling still
> need separate policy and TI hardware regression coverage is outstanding.

NS2009 speaks the same I2C protocol as TI TSC2007, so I would rather not
add a separate driver or binding for it.

Could you please extend drivers/input/touchscreen/tsc2007_core.c
instead? Chip match data for "nsiway,ns2009" can isolate NS2009
differences without disturbing existing TI hardware.

Polling when client->irq is absent, vdd/vref regulator support, and
standard touchscreen-x-plate-ohms or raw Z1 contact detection via
touchscreen-min-pressure also fit cleanly into tsc2007.

Please also add "nsiway,ns2009" to
Documentation/devicetree/bindings/input/touchscreen/ti,tsc2007.yaml
instead of introducing nsiway,ns2009.yaml, referencing touchscreen.yaml
so both chips share the common binding properties.

Thanks.

-- 
Dmitry
