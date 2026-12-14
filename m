Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219053;
	b=46SpQmeOhfZzTL/df9hUnw3MUp4VmVcHcg2SKA7oOzELiEroIvJZFAAMu/u47lRbyqkp
	 VmHMPf4yggf99vxenLLxBrcu6ufuaHO0uUg15jhA2Kw17zEkaFpF0mthWXqP7iEhULVaF
	 4FCVFYknv/GS1HUioCURpZDvtxQut8m85vKWUguU8KzKqHnB+6NkR3GTQCPnVzm/y6+Ud
	 H8E4kTstpcrgG8evm7AbBnTgEmikjEeGBs1EOuiqW3m4YSBMbC6yK0fKejk3XoTfn7RNO
	 /GrmYrRXzVQz7y0pzFUsuDKITPBhJUA/676M1uRWv7LaMGCi+L6Pe6qGK9V8+Jh28MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
	b=2kv4RQOi5KQh05eYICrBkuznrFTuJSJ2l+ukBsjlGlk+wXPE2afJyMtgj+KyQAqhS6K9
	 b1SwIibiZEWBPN2IqWUJg6P25uGpkwQ9NU4VFtk4re3xVxLwX1pm79Vye3exrNij8uN+m
	 3OKIbNRBgsm1KVhcPnFyr/KA158NDNEKvPA5Lt5o9/lhSlQ5SrKTWBHVuHYvpJGArPjsH
	 bMhw10pvW6UWqQjTgdnTDn7gLQVHf1KueDFpXgLnisMXjJXmZEwYi2Qc0/9f2BIEXJnHG
	 MhQaOzoIxEBE7mukfXmf+6xRLJe7uHNlJUbQypdtJfxyEuZ+pMpEyt2eu+GBAKsknFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9gB+spg;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24654606A330
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24654606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9gB+spg
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so4980438eec.0
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 19:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219052; x=1797823852; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
        b=d9gB+spgGty6JeaOk+WjljbvAyylaWcKCkBhoC4hUofTFm2ZVhLwzwQkSVTPcG9OxW
         K70fQQja8upvrix4qvyO/2q6lUK6eBsIXU+8oE/lmsCZBDGCfXdQEYSyQO+LNBch/O5M
         1XdkKh7JS9nKInmwbaBDlulM+ZTLLAEgRstUt6D7CbYSCEjrQpJHTbPcI9mtqZhS62fL
         3Uc1Bb3KVF9Z3et3PR47GtN0e0FNk+NmEjohHyXhPcaA2a1ihO0y9qyYQAh5VdhrQNDi
         eQMK+Ov+afvcFYWK2asNZLcCj12hT0235mSzzxV0Maw2/pRkmWjiI84m4y7dq5UN8nde
         2rfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219052; x=1797823852;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
        b=rZGBj3NR4eDvOsmNC7nwqCgJwSBUWY1DB0Wcg9NLpPRNMZ4lsM8lbGIPz7MdoTjCyX
         BADDfh5PEOMXi91dpJZqLTqrykm7nu/U3lu+Dy61D22CEvFSszMfI3O6xO8ZM3xl9HiC
         M3lPfgIxvA5LzZFkfOZwINY2PJmFgPYLEtBmYyRhaH13udDu2ULmbZGznXmuWXHNaKrr
         Q3WcqDYY2tR6KmR+2BTTo4OU2ngt4rI0px4+HJggezxzbNTdfSDmblz80qhKYvwcMFvy
         qG0JBjLL5Xn90fq/6Zcqe04yZdhgrwmkso+fBFsbxvqZdKd5sYmCODu/OWxjiPVcN9sL
         lXdQ==
X-Forwarded-Encrypted: i=1; AL+hErGnGMmVwQf9MyBb78pDhn1uRBI8+1iq3yz0xw1HPDK19vHis0FB7sTK41tvE3c6p95bD3mgMkw3CoqJIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG78OJH4rwpSXSIlBxrMp6qME20R02eE2uZa29hwPcNKpMDPbhC
	G0U0fhmp0+6bbfrjv0e/g4/U3vZMCmgH2b0wUbdTOSwwJjX3lLOXpsQu
X-Gm-Gg: AZFdTZdXkQVYlmLzScLpMhqhESn33TFpWVIyhvEy1I35ASfNRIRW2baOW+8MdcnVe2E
	gY1srYvO1lUFkeF6g0qc1kyBIySmY52Li5ctMARrK1gj2IXQQDvp2ufcLSaDWMrJtdvs40VuPei
	qCOdp4q4903YoXtU50e/obTN3+UbQODZlsCanHD+A5NRXKcqH9Er1eQFpVPsdAhhrFhazVu8W8h
	SS6nw4thSCwGTn6Td6oSmrXFfT1JJicUUYdOfozgNfUPPfeOpMIdqm6ifEJ28GuVZDpgITAcuzJ
	jogwtbH92mcLSNbaYuaS/Y6cN99iKMJduyjn1Eq/YzM5Hx6Bj81wQGMtX1ncdzCklSKR1yQ0JqH
	CZGxmOsE3SDgt6SZzMwjxJmVicV5WsFoaiI8dUP1RaCdl5RYcEGuAorPCkJlJ/pFGiew3g/dqNj
	xVpeUC5UQJqXua7c8uLO6TODC/fDrMzyW6/c81RnksFB5pzDenuJrPvJ+pa5NoYm7lH8XescKPu
	+ry6PgbDTdDXFsei1hkPgWJZ6PUUhX1dsIWc06FsBynjyWLQqk5c6Tlq50XUTWDsNF0TMoQCczq
	OZp1+AQ9kf0vZW4c3DJLVwGoWDuNhxi7/xqbNkV/qH6F5FlB/vm+Dgrx9ktcveVy1aRP
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr6992745eec.0.1797219052189;
        Sun, 13 Dec 2026 19:30:52 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm24535467eec.0.2026.12.13.19.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
Date: Sun, 13 Dec 2026 19:30:50 -0800
Message-ID: <369d682f9cbadb0fce61958073eccd75@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Henri Ommer <henri@ommer.net>
Cc: job@noorman.info,
	Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] dt-bindings: touchscreen: trivial-touch: Add hx83102d
In-Reply-To: <20261201195456.12571-4-henri@ommer.net>
References: <20261201195456.12571-1-henri@ommer.net> <20261201195456.12571-4-henri@ommer.net>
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

On Tue, Dec 01, 2026 at 08:54:56PM +0100, Henri Ommer wrote:
> Adds the Himax hx83102d touchscreen chip compatible string.
> The hx83102d is mostly software-compatible with the hx83112b.
>
> Signed-off-by: Henri Ommer <henri@ommer.net>

When sending v4, please put the dt-bindings patch first in the series
and CC the DT maintainers and devicetree@vger.kernel.org (using
scripts/get_maintainer.pl) so we can get a DT ack on it.

> ---
>  .../devicetree/bindings/input/touchscreen/trivial-touch.yaml  | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> index 6316a8d32f39..d0ee79ba096d 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> @@ -16,9 +16,9 @@ properties:
>        - azoteq,iqs550
>        - azoteq,iqs572
>        - azoteq,iqs525
> -      # Himax hx83100a touchscreen controller
> +      # The Himax hx83100a, hx83102d and hx83112b touchscreen controllers
>        - himax,hx83100a
> -      # Himax hx83112b touchscreen controller
> +      - himax,hx83102d
>        - himax,hx83112b
>        # Hynitron cstxxx series touchscreen controller
>        - hynitron,cst340

Please leave the existing comments alone and just add the entry for
hx83102d to avoid unnecessary conflicts with other pending Himax
patches.

Thanks.

-- 
Dmitry
