Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378468;
	b=ksX8MmIYYtisFtEgV/J0n4Im8BvE0YYOg0jaIhV33n4AnZej11dduSQxPdoSxVnTYV+U
	 s5szsoinqn8EFNGjUGESeycafTNhop5rvOn+42I8m9g0zfkCvCGNAaLvua5wEObPIgtWi
	 vriVK40lO1L+JGlh+t37v4hAwNMwyPGgXew+Tt/r5zSADTIN9Spuk3CDDVC2w/OdwdEfQ
	 u5pB1EUNzxFAAjwmLssrpn0nQyG/Xa2FZrcssR2QG+EOMTdLJjSovyhtVr39OiF1GWD98
	 TuMeioJ6+oS2pCUMB1cChsOHJaD0W3UtBcDiaGle+qvAacHF2SVZdA/ZoGxF0VZN/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378468;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ueg89IBFy9zSCFqGgfWx/qyL4hu/QFOezVuYToIsxZw=;
	b=MZ86LkQG50c6SKHwdlAcHL57WWAer7aHOYqkFluP2E0o7K95SSREkM/5zxxKPW3kjfeH
	 wqEgcCZy6pYcfqqJT5lCq1IISQaVKDh5I9K45eISUWrkAgd9RNa8HBLIJ4u0Tz09wWvPx
	 oE5D6ldz8Y0VeaT564upfzhwTDDZjtN9bJKuheDY7pADBjkGLRll1MXzZ2/5sNAKcu5sM
	 7Qa5EBLGil11o805hSIpZKQBOqflaHrSTxyaZTVtZDXMB4An2dhA2SJQdQoH5jej/MZmh
	 l7MZF5GJclrh3roVLpUqzds20WLMKTUCcqbLeMOM8vCm42k3kpwfdh9PCkw4HVT9bgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Zuyd6reK;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6206F606A32C
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 10:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6206F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Zuyd6reK
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 839D85340464;
	Fri, 04 Dec 2026 11:01:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1796378464;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=Ueg89IBFy9zSCFqGgfWx/qyL4hu/QFOezVuYToIsxZw=;
	b=Zuyd6reKzAQ+mq9ZkOEQ0HzpXSV+umpj68U4B1+PBK+Coc0f8uw8dMixlyHA2o9OQyIk8/
	K45ACFw8kEvEJa5aj/b6uMhNL1QBbCF9PgGru6p1oUeQjdispVDLnaIICJr/c6H1Q3y4Cp
	M5u8kcx+dq8lZj8cWLizHK7uPO9n5cg=
Message-ID: <d21c0091-3fcc-48ba-b5b7-263a69e7a6fb@ixit.cz>
Date: Fri, 4 Dec 2026 11:01:04 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/5] Input: support for STM FTS5
To: sthho law <17236081@qq.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
References: <20260925-stmfts5-v8-0-0fcf49e2c85f@ixit.cz>
 <tencent_3A2B31024DB51E413C6F87F331098FFBD207@qq.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 xsFNBF5v1x4BEADS3EddwsNsvVAI1XF8uQKbdYPY/GhjaSLziwVnbwv5BGwqB1tfXoHnccoA
 9kTgKAbiXG/CiZFhD6l4WCIskQDKzyQN3JhCUIxh16Xyw0lECI7iqoW9LmMoN1dNKcUmCO9g
 lZxQaOl+1bY/7ttd7DapLh9rmBXJ2lKiMEaIpUwb/Nw0d7Enp4Jy2TpkhPywIpUn8CoJCv3/
 61qbvI9y5utB/UhfMAUXsaAgwEJyGPAqHlC0YZjaTwOu+YQUE3AFzhCbksq95CwDz4U4gdls
 dmv9tkATfu2OmzERZQ6vJTehK0Pu4l5KmCAzYg42I9Dy4E6b17x6NncKbcByQFOXMtG0qVUk
 F1yeeOQUHwu+8t3ZDMBUhCkRL/juuoqLmyDWKMc0hKNNeZ9BNXgB8fXkRLWEUfgDXsFyEkKp
 NxUy5bDRlivf6XfExnikk5kj9l2gGlNQwqROti/46bfbmlmc/a2GM4k8ZyalHNEAdwtXYSpP
 8JJmlbQ7hNTLkc3HQLRsIocN5th/ur7pPMz1Beyp0gbE9GcOceqmdZQB80vJ01XDyCAihf6l
 AMnzwpXZsjqIqH9r7T7tM6tVEVbPSwPt4eZYXSoJijEBC/43TBbmxDX+5+3txRaSCRQrG9dY
 k3mMGM3xJLCps2KnaqMcgUnvb1KdTgEFUZQaItw7HyRd6RppewARAQABzSBEYXZpZCBIZWlk
 ZWxiZXJnIDxkYXZpZEBpeGl0LmN6PsLBlAQTAQgAPgIbAwULCQgHAgYVCgkICwIEFgIDAQIe
 AQIXgBYhBNd6Cc/u3Cu9U6cEdGACP8TTSSByBQJl+KksBQkPDaAOAAoJEGACP8TTSSBy6IAQ
 AMqFqVi9LLxCEcUWBn82ssQGiVSDniKpFE/tp7lMXflwhjD5xoftoWOmMYkiWE86t5x5Fsp7
 afALx7SEDz599F1K1bLnaga+budu55JEAYGudD2WwpLJ0kPzRhqBwGFIx8k6F+goZJzxPDsf
 loAtXQE62UvEKa4KRRcZmF0GGoRsgA7vE7OnV8LMeocdD3eb2CuXLzauHAfdvqF50IfPH/sE
 jbzROiAZU+WgrwU946aOzrN8jVU+Cy8XAccGAZxsmPBfhTY5f2VN1IqvfaRdkKKlmWVJWGw+
 ycFpAEJKFRdfcc5PSjUJcALn5C+hxzL2hBpIZJdfdfStn+DWHXNgBeRDiZj1x6vvyaC43RAb
 VXvRzOQfG4EaMVMIOvBjBA/FtIpb1gtXA42ewhvPnd5RVCqD9YYUxsVpJ9d+XsAy7uib3BsV
 W2idAEsPtoqhVhq8bCUs/G4sC2DdyGZK8MRFDJqciJSUbqA+5z1ZCuE8UOPDpZKiW6H/OuOM
 zDcjh0lOzr4p+/1TSg1PbUh7fQ+nbMuiT044sC1lLtJK0+Zyn0GwhR82oNM4fldNsaHRW42w
 QGD35+eNo5Pvb3We5XRMlBdhFnj7Siggp4J8/PJ6MJvRyC+RIJPGtbdMB2/RxWunFLn87e5w
 UgwR9jPMHAstuTR1yR23c4SIYoQ2fzkrRzuazsFNBF5v1x4BEADnlrbta2WL87BlEOotZUh0
 zXANMrNV15WxexsirLetfqbs0AGCaTRNj+uWlTUDJRXOVIwzmF76Us3I2796+Od2ocNpLheZ
 7EIkq8budtLVd1c06qJ+GMraz51zfgSIazVInNMPk9T6fz0lembji5yEcNPNNBA4sHiFmXfo
 IhepHFOBApjS0CiOPqowYxSTPe/DLcJ/LDwWpTi37doKPhBwlHev1BwVCbrLEIFjY0MLM0aT
 jiBBlyLJaTqvE48gblonu2SGaNmGtkC3VoQUQFcVYDXtlL9CVbNo7BAt5gwPcNqEqkUL60Jh
 FtvVSKyQh6gn7HHsyMtgltjZ3NKjv8S3yQd7zxvCn79tCKwoeNevsvoMq/bzlKxc9QiKaRPO
 aDj3FtW7R/3XoKJBY8Hckyug6uc2qYWRpnuXc0as6S0wfek6gauExUttBKrtSbPPHiuTeNHt
 NsT4+dyvaJtQKPBTbPHkXpTO8e1+YAg7kPj3aKFToE/dakIh8iqUHLNxywDAamRVn8Ha67WO
 AEAA3iklJ49QQk2ZyS1RJ2Ul28ePFDZ3QSr9LoJiOBZv9XkbhXS164iRB7rBZk6ZRVgCz3V6
 hhhjkipYvpJ/fpjXNsVL8jvel1mYNf0a46T4QQDQx4KQj0zXJbC2fFikAtu1AULktF4iEXEI
 rSjFoqhd4euZ+QARAQABwsF8BBgBCAAmAhsMFiEE13oJz+7cK71TpwR0YAI/xNNJIHIFAmX4
 qVAFCQ8NoDIACgkQYAI/xNNJIHKN4A/+Ine2Ii7JiuGITjJkcV6pgKlfwYdEs4eFD1pTRb/K
 5dprUz3QSLP41u9OJQ23HnESMvn31UENk9ffebNoW7WxZ/8cTQY0JY/cgTTrlNXtyAlGbR3/
 3Q/VBJptf04Er7I6TaKAmqWzdVeKTw33LljpkHp02vrbOdylb4JQG/SginLV9purGAFptYRO
 8JNa2J4FAQtQTrfOUjulOWMxy7XRkqK3QqLcPW79/CFn7q1yxamPkpoXUJq9/fVjlhk7P+da
 NYQpe4WQQnktBY29SkFnvfIAwqIVU8ix5Oz8rghuCcAdR7lEJ7hCX9bR0EE05FOXdZy5FWL9
 GHvFa/Opkq3DPmFl/0nt4HJqq1Nwrr+WR6d0414oo1n2hPEllge/6iD3ZYwptTvOFKEw/v0A
 yqOoYSiKX9F7Ko7QO+VnYeVDsDDevKic2T/4GDpcSVd9ipiKxCQvUAzKUH7RUpqDTa+rYurm
 zRKcgRumz2Tc1ouHj6qINlzEe3a5ldctIn/dvR1l2Ko7GBTG+VGp9U5NOAEkGpxHG9yg6eeY
 fFYnMme51H/HKiyUlFiE3yd5LSmv8Dhbf+vsI4x6BOOOq4Iyop/Exavj1owGxW0hpdUGcCl1
 ovlwVPO/6l/XLAmSGwdnGqok5eGZQzSst0tj9RC9O0dXO1TZocOsf0tJ8dR2egX4kxM=
In-Reply-To: <tencent_3A2B31024DB51E413C6F87F331098FFBD207@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 09:04, sthho law wrote:
> Hi David,
> 
> I have been bringing a Meizu 16X (SDM670) up on mainline and its panel
> uses an ST FingerTip controller running FTM5 firmware: chip ID 0x3936,
> read through the 0xFA hardware register window at 0x20000000; the CRC
> register 0x20000078 reads 0x000002c0, so the 0x03 error mask is clear.
> The FTM4 probe in
> stmfts.c fails on it with -ETIMEDOUT after about 1.0 s, which is exactly
> what your series addresses.
> 
> I have not been able to test your series yet, so what follows is only what
> I verified from userspace on the raw I2C bus, because the GENI controller
> of this board returns zeros for register reads and the panel had to be
> moved to i2c-gpio.  All of it is consistent with your FTS5 ops:
> 
> - After a soft reset (register 0x20000024 = 0x81) the controller reports
>    event 0x03, controller ready, on 0x86.  Its firmware runs from flash, so
>    no download step was needed.
> - Scan mode "0xA0 0x00 0x01" (active, multi-touch) works, and with it the
>    panel reports 8 byte records: 0x13 enter, 0x23 motion, 0x33 leave, with
>    x = ((ev[3] & 0x0f) << 8) | ev[2], y = (ev[4] << 4) | (ev[3] >> 4),
>    touch id = (ev[1] & 0xf0) >> 4, and ev[7] & 0x1f as the number of records
>    still pending in the FIFO.
> - On a 1080x2160 panel the coordinates run up to 1079 and 2159.
> - The interrupt line stays low while the FIFO is not empty, so the drain
>    has to happen in the threaded handler; after s2idle resume the same
>    initialisation sequence is needed, as your series does.
> 
> If another test platform is useful, I can run v8 on this device and report
> back.  It is a plain I2C bus, level-low interrupt, avdd and vdd supplies,
> 1080x2160 panel, and I can iterate quickly.

Hello.

Happy to see another phone may use this driver.

For the integration tests use the linux-next git tree, where this patch is 
already commited. Any additional testing is useful. When tested, please report 
here on mailing list, and if you need specific fixes for your firmware version 
or something needs to be adjusted according what downstream STMFTS driver (from 
Android tree), try to send the minimal fix needed against the current codebase.

Thanks
David

> 
> Regards,
> sthho law

