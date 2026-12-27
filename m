Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351264;
	b=rlmsvGcxBXUtGwyeu0J4MmK58rIlqE9UMV+WFiUMveYLKz7aJQvPIrPKCMzTKG6vwDh0
	 tZ62CD2tERVWotPOiULvIfTcng94jeAdd7Ek9A8sUwo/4QRn3Bcn4Qw2d9yFk1ny/f8Xn
	 MF65SbXCwnC4fH8g37amQ5+ni0voNXK/Veg/bxyQRbbZ3cPVZtVYLiYljSmA1h1ESs1Mz
	 8ZOorExGRi6ejPGi3d0M0arWMJJSpHXeRXTEPZi10DOxJ838b6BBc9nzT9kkMy3QHVmFL
	 aVUsWgc1WKYoNAieqGiBVPPnb5JQGFglfEqbQJH7ZCxZK7NR5Fwz3WCy2LXZ8JVTFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=evDXIlU+Du7WKRwo3MUC+lc4Ien2E0784jCxhXXnyxk=;
	b=lqTAGJOMqbdU7IuSVZaeF5SMUcMO44xAJWd7O6SwUKg4ZC4wDE76O3QqyfD/WASbpDH6
	 UvBlewIsqAHe6+2EsHunBM8SW6RHcxSPlDB4/rY7YSfEAwEDCugs9fMbt5GBvZYMh2PaK
	 oMCBNs4GYgeX2f5ZYPoHEoPV6kv08lWXquhcTrpNE2La0oyGdz5PDLy7owfkbHgZNWUjQ
	 hVlP9FFHi1//OplUF6yr6vMxyQw9kLtPxklt4nMpIiMDD9M38Bt0eRCImTesUMc3QkgHa
	 inNB1AyL6+/MANIT7Ghuj7VkhlS2xVo81sJHkdTlvipcxx5tucWhvG91i24B/4Tx6RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3jOf0zn;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53D7606A31F
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 06:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3jOf0zn
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso7333453eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 22:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351263; x=1798956063; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=evDXIlU+Du7WKRwo3MUC+lc4Ien2E0784jCxhXXnyxk=;
        b=F3jOf0znsuoMdxYXbH+oPg+Q87Wtjelz8CmKkOuZ8rBF5OOUMyW4PCU3X50LvbbY3u
         CerFmu0T71VW7MU/tBMLJpf7Nw3juWltUBxEbw1ee8TPeb9lwiXPhz72ipf6hQoPmsZy
         JhjCvvfLbcnKcq8jUxBX4UjMOB/sUbU+rMxbjgrXDU0Jy8SOETCVaRD6OtDQpzOaOnDG
         8UEM5chkb2NBTcraVpOFt98InI2y6or9c0QmWKlIfMoerr4OBGLQObljOUm1Kzr3iRUa
         O0h5j7g58zLsYovznDry74sLMGS4ISxV09OEA8uxfqc9TfDxxefoTuza/fVS57LWA7V0
         NjNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351263; x=1798956063;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=evDXIlU+Du7WKRwo3MUC+lc4Ien2E0784jCxhXXnyxk=;
        b=QxmUZqrzUI9O9JZ8b10eX15tVF2ZmlsfBPn40oF9uxj5Sacfi2KQ4OPriWybbcpVya
         PMrLSJebn5f05nRY1NzjZQzltlPuoCTgjZuaTUa0OsCXuEc0eFYaLrMqWoHQ4Cw6pN9L
         y+64IY0sX6F8v9yQ30CK38KeeKKPLi5Iw2dOEO2+nve8rYPr3SSVT5Ip955WPNC96ntq
         G0eXc9+NgF+r0W9fbvcpsaFNH6hyCUospdD9ceZW1AWNxtaerW8ikvLVakSiOzkkTtjF
         2NR+m/mC+uLkmSZWfqKa6Xcf55J9QArtl7lPrgM9uowuwXLfJ+loPuEbqih8JcSMZAkU
         LDEw==
X-Gm-Message-State: AB4q+uEwd9niOcvSihy6yuL/sNVXUvMYOSP5m5qbwgx82mcoiYcRSgNR
	8jh4lQzNT8nxSqqQdwYQJxsRUUYWFAqAstMbFhpCG9CAUI2EjnaWYMxi06FQYQ==
X-Gm-Gg: AZFdTZern9MQzRSAHgN3gSUcyeRTZP6vJZI866vaLEfpw5IBni4xW1Sxd1jcJVkpA4C
	MNlW8or1j30+AJD6U3d77bGBUlhevT1/66JnhELVwmVu9Ng+hSYmQSITbxKFBpCuRMViU5MQpck
	TgiNJ1q3YCUx02bmnyO+yYioXohQQmF6JwFe5WtLblMt7SXCrtrfzysVwGTFfVI74RahyblsRuv
	KwKWvRWsh6JfkQe0e/DUhK4jQQOZpQDIYu40HIA8iKSlpXirb+W7XCthCAYxU0JvoGQdGlkMXfj
	Kb3aM2+FbsudNQ8Ce7GbtJoqKjzGdDKdKrXb3hftjJAAPWBx9xozXmfhc0CI7D7ZhJvYVvlGksu
	6/y31PjjZcklCWsqik7s6s76/gS/FE+ixLyJpLyle+aIkZMx7E92PhtxfvXK6Ev74B8IADCzsob
	QOuU3wmHAsPFNfrGZtrHc8kOzKkEGjdwRJts3gGb1s5BijE9ulmRaZATzeduTyQ3q/wjU/gW0BT
	q8mv+btPweEl/Z5Ntrk1gVTDLNG2Upa/HnH53anb5oHqT1jbED27oUrMVPC2xm6BAJH7OaoZTm1
	SSAgNg9ZOtzDjzZKnQiw52ntPTVZOjHyOP5Wh2AdNXPITE7gid7uwV0fcps+Pqmcjli2votrryI
	ZNioHHLUpXQ0kVyQ=
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38b277eaaa9mr21479147eec.19.1798351262710;
        Sat, 26 Dec 2026 22:01:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm10942381eec.17.2026.12.26.22.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:01:01 -0800 (PST)
Date: Sat, 26 Dec 2026 22:01:01 -0800
Message-ID: <9a7add2403afd451e8bb52b7940557f9@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Philippos Boon Alexaki <palexaki@xs4all.nl>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - add support for the ZD O+ Excellence controller
In-Reply-To: <aW4k_eiMTHT1mU2x@htpc>
References: <aQPtBpx6bQMCw1tF@htpc> <copxfwjjvudsgq3s72wqimsdcqmrwxzjry3wweg7yrifr6s3cd@gv6w23g4open> <aW4k_eiMTHT1mU2x@htpc>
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

Hi Philippos,

On Mon, Jan 19, 2026 at 01:35:09PM +0100, Philippos Boon Alexaki wrote:
> On Thu, Dec 18, 2025 at 09:08:03PM -0800, Dmitry Torokhov wrote:
> > On Thu, Oct 30, 2025 at 11:56:06PM +0100, Philippos Boon Alexaki wrote:
> > > +	XPAD_XBOXONE_VENDOR(0x11c0),		/* ZD O+ Excellence */
> > 
> > It is really weird that the matching is added for XboxOne but the type
> > is set for Xbox360...
>
> This is a typo, it behaves like a Xbox360 so this should be changed
> to reflect that. Should I resubmit my patch?

No need to resubmit, I fixed it up to use XPAD_XBOX360_VENDOR() and
applied.

Thanks.

-- 
Dmitry
