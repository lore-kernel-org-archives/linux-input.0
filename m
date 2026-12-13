Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142266;
	b=2p9bYktEjZBlvZdso0oPar46VaK2g8dWRY5i5jMHK2l46TOxDgrR0DNvaHNMrMs6p7sE
	 HORtBGL7C6W83wy+nboY8g4HKEa8i8PgcA3eruplZNKJ0PGT23lUcIy7Z7Pmtsq9IhJfc
	 T+tGWaXmLQzXf3CxHx9k9yYTeKWeZWUKbps1iPwPZm7Rsx5NEXCf4yY3yO0ufsCS/z3kP
	 W3M8/fVrKUeX930IfG5JGIhXpApggFJnZuCocyGQZMox9mlim1CMu4GG4Mlt86fsAADEP
	 0mA0yAp+EkFbWI+kwcUKCNK/OQKkUYUdb94wkOFq76ixq9RGCIjFdnDXthAZ8UMSKjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
	b=GUZSVSCqyZ/DSt8T+V/sguf9p+W8QmJTA/NBqJGHXWISmEFiACBITDti9J9zdhyYn47I
	 R8ONj6NPpknVuy5+VeAyLww+0TJ5+DthczDdGCP601oNF4PXDHAs+OvsHe1eqYGW0loGv
	 AEqemxaAgWwyRHUTgwJ4arvWirK7vjMxW4r2DgQdYMrB4rfTpHGp85KE5mAZclmTyahc/
	 OjNX3l+rVLMMFfM5F3Sx6GNOGP8oeylYd0wgGjwcLet2qBYMcne6RJ65YLekA4/O/srEe
	 dBWHm422Kzm6RCavDtnkPHqrpGpjEtip6xxqw9PARJLCEB8Vaa01WP2Wao+qyHR8D5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBN3mMCp;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4554606A327
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 06:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4554606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBN3mMCp
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso2415125eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142265; x=1797747065; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=xBN3mMCpGh294+0X47Mdo0xONF+boqQbWBqg1xCOmiHdMUyLT5zGgGxC8jq8BsSLYo
         YryeOvN2/DxndcfoSdzZeOZuuZ2dNnfe0pgGqEDNA+gvKi+t6t+Pp81uFcPhCZzmzvc7
         sb29puQx7pCISFJwXUiVitTetNh7ZumGoj0fH7eQkPsVGpd1TbVNEPZkcgx4BK4UdVaQ
         pDO0rVTVvFhDT8sYcfOiN+0XT6eD/hRtpZ5eWDst3a1V0ilHDXRa7er3heZOA7Ld+uiR
         2/ueiZM6fA0OiM6Fbz8npUs/Hz8evOtZHCF4VztTHqhLfBEnH9xrf188ZtBdN04RvnzE
         JxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142265; x=1797747065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=LUSiVp8BEKJ6xzb6KRPDf98GWh/kx0aTq/L48Nb6NyQ4YkjL6hCLt8wSnmu7wQFA4U
         UYZSDYWxNatX4E7SbejjLbSXA4vGAObRgdDzJlfTNl86LzS+HMiDUA4oUHUOmAgzbjNK
         F+Yu8wEpqJUMT2tFFieVL+cLNOyXW2562G6wz4P4ksAkUMyGEJM2yPsJG4LggPN+tKNP
         mD+cFms/QlGX1ZSCejePaVgrijI+TkDcjwaS3/CFSh2qoJAxWWNQKdqpchErq+vTOJ8d
         v0AvWiJpnp1BV3CUkdpx3Vbjxr5y/Ta0tgMUpeOFKooqjAmXO42IY9ttJUzk3FzRKAv4
         jh2g==
X-Forwarded-Encrypted: i=1; AL+hErENR0F/DSqq4+K/0DeT2w/ldfQ6Yjl6CcKLoUMX0hmO4cZhlNZJhWR6nbAFTy6EYCPHu1k0ATUp6Tt4ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ErE379H5mQxfWvZWbg2m95K1c2LdBNOpSW8Mp8sDEcguou+7
	b8fIqcsTBQbHz4Ix/atXf8X32K6fwMxhXUsOh7UwE5qFmUHh0T5qOGOW
X-Gm-Gg: AZFdTZeysaDGQT6CQsl+DMkcX4S+ihHTHUqHkpPsAwIbY5sfbdD+6yul0SMDqXe34f2
	1D0ZlcRjGdLh8TXSqZx9iD55Bb2njxmyXXTjY3GA9oiytfJeU79u1ZxT+vrvRuhj2tTmZBEoZnf
	ET0L2Qtzevw9K3+3JWGxi3BfVDUOghS04ctpcBAiu2xWBZaxv0ovwOP5uUr9Bg771qixdqoRU/k
	rjIxCqm5xZwALZ5CFxj1A04KmrSNjdC/BGVU0TJjKUg+V/9TvxMImF9iY40D/cff76pSkGRWxX5
	Xn+SRi/1+OvQCDFUrV30tMB0Tlg9dRc7Vycom3nZ4z4OZ2LjVmZ8Zm2Z8lRQt1rv5lwxE8Q5q7S
	jFp2ICeibz4Kh9MShesc58fETyp+Nah1gSXSpIz8oNaQt6ojqu5W8/n4HEBwZKgKXS5vHKK1nRX
	k018bdPvbdoFap1ZwphHlexmCU7d+8XHe53mLRRE5ssMWiBrgmnTiCA1RzRk0tShAEMXHpeirbS
	tVIGuMGuGLCUmG/bvQ62/Oez+U118YBhAIbxqrV97nCe0d3tjI0aAcI/p+S1/Kk6OkosmeX6TXv
	hUUFaDNrZ1CQ0mu+hzXlnllSP6m05UbI+L/KeDTwPwTVGhu+cZ40Ea5at8PSX6nf3nAPMkA=
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr3236643eec.31.1797142264730;
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm14592975eec.23.2026.12.12.22.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Date: Sat, 12 Dec 2026 22:11:00 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Takashi Iwai <tiwai@suse.de>, Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>, 
	=?utf-8?Q?C=C3=A1ssio?= Gabriel <cassiogabrielcontato@gmail.com>, Jude Gyimah <jude.gyimah87@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Arnd Bergmann <arnd@arndb.de>, Hemanth Selam <hemanth.selam@gmail.com>, 
	Zhao Dongdong <zhaodongdong@kylinos.cn>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, linux-doc@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, cocci@inria.fr, linux-parisc@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>, 
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax4xZnu0cN5CBRJk@google.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>

Hi Ethan,

On Sat, Dec 12, 2026 at 02:02:05AM -0800, Ethan Nelson-Moore wrote:
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

This is not about availability of converters, nobody is choosing an old
ISA card for their modern computer. It is what is available in an old
box that one might want to play with.

> 
> Numerous sound drivers contain gameport support code, and the kernel
> also contains input drivers for many gameport joysticks.

Unless you are removing sound drivers as well I do not see the reason to
only remove gameport.

> There are also
> a few standalone gameport drivers that are not coupled to a sound
> driver. This adds up to almost 10,000 lines of code that likely sees
> almost no use in the real world.

That is likely true but we usually keep such old drivers anyways and
remove them when either there were extremely limited number of devices
or maintaining becomes significant burden.

> 
> Reduce future maintenance workload and eliminate this dead weight by
> removing all gameport drivers, documentation, and support code from the
> kernel.

So far the maintenance was very minimal. Maybe we should tell the agents
to avoid looking for security issues in those drivers and we can leave
them alone for few more years.

Thanks.

-- 
Dmitry
