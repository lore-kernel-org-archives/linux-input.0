Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378245;
	b=pJ8a/ON8wpYzmp1nmYMPg5wEuq96xXOGNv4sLk9zx676uomGN/669sYmHUyY9bEoVkmN
	 ZLTKhPQNQ111HWGBFz7MtqbZi/fPezAnfT7tek8SIjG8BtcPSYg16Jwfl57MNGTJARd9t
	 be5CrnSpCeBqmK4YhKjxauvN/FcKUByDg1KCd3gpCqnWIAKsAh+UPlGZ201FSzy3/rVq/
	 VQUFWavHASVtFcOyQXg8oA2WgtwNPmH6kNSdem11nyhv/Yq6TKK2x6Y/+lb+xzM5W6a5h
	 PR44wcbzhok2SK1qsfj170M7wVOHHHI9xsKGy07KYSV5ZlvUKMeLMs63aEKwGnEDJdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JUSvdRgravSBtOGLlCJKGMsOzLVbpg1SoeLceBDiJOY=;
	b=D88g2Mg+kzEPqglNER8Suq4UDWzGSLHDVBicAgfX9YbXuLfh8pxBmNis9Komf1Ek4NCn
	 zT93xVtM5zm6QtRfo5SgG9dlLWA5tPqadywB+XOuIBo/GtAr3WXDgMU/Q+z6sluiNX1eJ
	 ds9sF48LC7vHKGUhUzgpuuYGXxTUvMQq5VU3E91ehyIhtf/3btK8VALdMbrrSCowPIOM8
	 OndSJVvTwWylAh7vKGmKDrC/h+BFYGFe6hxS+tu5lC/4pFEvXskAuvQXA+Yx1ch+UMgQv
	 o1DZzF+VxChyGr/YK7RFDd6S4kAw0U8n8XbQx8hxywNwEA7QhwLeMHalRlh/OZYvhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2piOWgm;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30C7606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2piOWgm
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so1956077eec.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378244; x=1797983044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JUSvdRgravSBtOGLlCJKGMsOzLVbpg1SoeLceBDiJOY=;
        b=p2piOWgmNkG6wqJfNVqVqQApl+MmpvUiR4J7unlpnce3QQE0B025zKQBV0/bZd1DaJ
         JymaqMoYyf8mEjG6Jfm/yMI0yrZqolezg53VhiSRFPDIbhKiE/nCaNKz6r79hJjnMm9/
         Q2rUOe8MXUIO8q1WEbwldr5d5IMChUrOkuHDkmWggbG5lrKjwAcLMJUeAKEkMXr7vppX
         bGQwlIagXldxx/G4RAqp716YWJx7zgOKF8ko4T6oKgyiyLRrZPiIxZso7yL6M3HTaFYG
         cSMp1qcg7VnHnBPlxzpfS5riH4uP0Gwve98WsGaBwf2vNY0obL4mAg22zcOYaTyWpxx/
         NYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378244; x=1797983044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JUSvdRgravSBtOGLlCJKGMsOzLVbpg1SoeLceBDiJOY=;
        b=Li7ZIEgpd5v/7rskz/CS2vpbFlRZpng7EX60y8BqUl2lZooqhrh5lsoVTluo+jJ2HV
         DveNokYwiw7AcMcsHezKGXCj88fXyteH5KYLMz/9uw5TPIaR+yk7W8JQxiX3Hv9CVQEf
         cyQivPTbQLOxxSRPdo2saNTaySYLCCPkkTdx2x6pC8Iwf6e6OzpTLmHHLqBNWlZC4wd2
         WG49QZUjIVD/Q21R30FqlEkrH/1Yc9E+l5dxgZAObMKuxCx/+BQQJmGoJHuc9/NIR86h
         w1Isa2q45ll2JYYYHV9jV7CdoJn5bFDJ9Fs/6FELovNmKQQ7NcxHgCP8umoHytS4en3L
         A//A==
X-Gm-Message-State: AB4q+uHD+19Gr4hi2gEnN+tAUwMdrR49pz3EkvXrYgmp0bNZ+wK4SeYg
	Fq38rLobBzwng24MRslQ7h4YPUZ2YPrEc9HSG5zD/C+9CAhBtVpIUt6w/OfH5w==
X-Gm-Gg: AZFdTZePnYhpgSUNXGsV16+U/tNwg08pg+uLCIYcCPFaSb2NcTUNORzy87dQVWKRtlX
	NLpuumxT+Jr3/rkpefeGEBd2dk8mDUplkfLzzMPvlAD+Vckz4ei3tPmvYgNqgC0t7xASF6gp7mi
	HBKinMBv71/Huu1sZAwTuezzJ6n2tW5eEzGmvTaQMIC25KAw2JSck9YfM5JP89R4ifv6Tg68eGN
	xuQuP2uBpEh6KBbmB5JJrrrHreFKR3nbv+nPsl3/q0gCRoBCv3nPoWh1ga7uCPsmBoKTYSsO3Zk
	Hfo88Uymjp7Ps2r0AjkL27hbsEQhfJuLZZHqAce0iPeKoZH+udYQ4FtLFQXbK8+jUN5MN2QM3ir
	K1pYlwUwtSqAhE1IWqGG0vM9gxU7QEhpR5bHliV4QF5cMH2kxHx+f088AAfRSJz3s9GNrFxn5Ho
	ZvE3kR8xiPz2n0YYqH5sSmHoq2YFUYHj1Vq3paFXpXy3v130p+OQJSSyzAH/s3pyTPLRCA01e/p
	bxfJhxWdytsap/AQHU3NsYVrtKQhA7HmNaJypdCJLYOLekj/IY2FLCyZYLvmqQGobAO2DzW+rbd
	cLOM/EPYc9pIN+sLLbQYOqeyfUt/vhog3m5DsEAsN4g/BFh6d3SOmFe/xfhaqjPgpsedLzw6kQy
	aZumCPpucPOLlGdlH
X-Received: by 2002:a05:7300:b58b:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38a57695fbbmr352778eec.19.1797378243783;
        Tue, 15 Dec 2026 15:44:03 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm8638029eec.9.2026.12.15.15.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:44:02 -0800 (PST)
Date: Tue, 15 Dec 2026 15:43:59 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Thorsten Blum <blum@kernel.org>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH 1/2] Input: amikbd - mark amikbd_keycode as __initconst
Message-ID: <ayHQuRplWuX8jUXM@google.com>
References: <20261212162655.296507-3-blum@kernel.org>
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
In-Reply-To: <20261212162655.296507-3-blum@kernel.org>

On Sat, Dec 12, 2026 at 05:26:53PM +0100, Thorsten Blum wrote:
> Declare the read-only amikbd_keycode table as const and mark it as
> __initconst because it is only used during initialization.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Applied, thank you.

-- 
Dmitry
