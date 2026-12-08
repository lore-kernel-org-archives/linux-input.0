Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755095;
	b=E4sG4AQlXHfFW8pTuyTS6zx8WPDPN5PBesI9TvhNCqTNpf0NgkGFcKGMWlZ8JBKnUAwL
	 XIwPBbbBdQbp2NSqZKuJP8HyCZHJhVVvAtDOcr0KYlv7wdjC1ScuCaYbJilf9Ini9hUsz
	 BdWdpyyEgQqFJ0wXpx1vWdWGp8Z482FzTlAMS2lGszUTvWzUaZwjA/0T/uSytefYawj+G
	 mJ1PbQs5Y0rte/VcL2jhtAmXjsKGhJp3Do71iG7HcKKQ5U81qlZ5EUZIi3qpIVQf8ZAL4
	 Qx7anWBrCsAerJejhdBfsb0PXA+uZqZXURm4Q4chB4AHGBLXDavgtFM46qdBwL3Uv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755095;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Lr+ItpaquKrnL4x9wwV3W93H/ACbMPpPO6mpA2m8pQw=;
	b=PklJsxSeKFIu06wyyAtxf/YcmYeyDz4bGrpOxhaUv3HH8DYKpTLyuquayKC3zlqdPeiR
	 wksnT3PchtCBdMiurN4UzBXPcDysHn5FVtY6PDbtZFgSCGYg62osTVxvGuYZMU3tYjWgr
	 4sqyZ0IFtT+ZSOT2Xf0z39DAEvzYA/Ppv8Z5yxZ7CYKa9On8i8egLkGFZmasK8uw8K1wo
	 6yJRPRRtbRrZyOcRlAI1UUcOJAMrLLKl9f3u2vd1OYcm9S7ncDc/FDPhzzHVNgWu55aSj
	 TC+hVwbD3DZP5H70y+XqnlHb+t3qVUiFGMW2FtLBBIdKuPkX6igYha0wErv79S1nb8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Cfgz62xv;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E690606A31D;
	Tue,  8 Dec 2026 18:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E690606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Cfgz62xv
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 8F7CE53403C2;
	Tue, 08 Dec 2026 19:38:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1796755091;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=Lr+ItpaquKrnL4x9wwV3W93H/ACbMPpPO6mpA2m8pQw=;
	b=Cfgz62xvyY8zjrDLyV2KC7egRzCB674q6aiQeawX4+t3fLMFfBCo7WoJ7HGDyfO+wUQhz9
	CpM1Q1oIe/6Q7xQiRMln9dKpeSCq6DWt5VOeVy/Gq6sSEfgswpg9pGpAbLh9+deUCzN17n
	Hn5fjKSVdMzr4EKw64nR+tRcoFTdWuE=
Message-ID: <a6ece62b-cab1-4554-9e0b-776357c5cf8c@ixit.cz>
Date: Tue, 8 Dec 2026 19:38:11 +0100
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
Subject: Re: synaptics-rmi4 third-party quirks: OnePlus 6T clone S3706B still
 fails in F01 probe ("Device was reset during configuration")
To: renato.mandic@aon.at
Cc: Jason@zx2c4.com, caleb.connolly@linaro.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, dmitry.torokhov@gmail.com,
 kauschluss@disroot.org, krzk+dt@kernel.org, krzysztof.kozlowski@linaro.org,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 matthias.schiffer@ew.tq-group.com, phone-devel@vger.kernel.org,
 robh@kernel.org, vincent.huang@tw.synaptics.com,
 ~postmarketos/upstreaming@lists.sr.ht
References: <000001dd8742$79112160$6b336420$@aon.at>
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
In-Reply-To: <000001dd8742$79112160$6b336420$@aon.at>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 08/12/2026 19:32, Renato Mandic wrote:
> *Subject:*synaptics-rmi4 third-party quirks: OnePlus 6T clone S3706B still fails 
> in F01 probe ("Device was reset during configuration")
> 
> Hi David,
> 
> thanks for your work on the synaptics-rmi4 quirks for third-party touch 
> controllers. I tested them on a OnePlus 6T (fajita) with an aftermarket display. 
> Touch is still not working, and the failure seems to be in a part the v8 series 
> does not cover.
> 
> *Setup*
> 
>   * OnePlus 6T (A6013), aftermarket AMOLED panel with a clone touch IC
>   * Nura (formerly postmarketOS) edge boot image 20261204-2141, kernel 7.1.0-
>     rc1-sdm845, RAM-booted with fastboot boot
>   * rmi_core contains your series (rmi_s3706_fallback_pdt, the F12 fallback and
>     the product ID read are present)
>   * Tested twice: once with the stock fajita DTB (compatible = "syna,rmi4-i2c"),
>     and once with the touch node changed to "syna,rmi4-s3706b", "syna,rmi4-i2c".
>     The result is identical.
> 
> *dmesg*
> 
> rmi4_i2c 12-0020: registering I2C-connected sensor
> 
> rmi4_f01 rmi4-00.fn01: found RMI device, manufacturer: Synaptics, product: 
> S3706B, fw id: 0
> 
> rmi4_f01 rmi4-00.fn01: Device was reset during configuration process, status: 0x1!
> 
> rmi4_f01 rmi4-00.fn01: probe with driver rmi4_f01 failed with error -22
> 
> input: Synaptics (efault) as /devices/platform/soc@0/ac0000.geniqup/a90000.i2c/ 
> i2c-12/12-0020/rmi4-00/input/input5
> 
> *Observations*
> 
>   * The PDT is found: fn01, fn12, fn34 and fn55 are on the rmi4 bus.
>   * The hardware IRQ works. While I touched the screen, msmgpio 125 rmi4_i2c
>     counted about 1250 interrupts. The rmi4-00.fn12 IRQ stayed at 0, and /dev/
>     input/event5 produced no events.
>   * Unbinding and rebinding rmi4_i2c gives the same F01 error, so it does not
>     look like a timing issue right after power-on.
>   * On Android (OxygenOS 11, vendor synaptics,s3320 driver) touch works fine on
>     this panel.
> 
> It looks like this clone keeps the F01 "unconfigured" bit set in the device 
> status, so rmi_f01_probe() returns -EINVAL and the interrupts are never routed 
> to F12. Would it make sense to treat that bit as non-fatal for third-party ICs 
> (e.g. fw id 0 or the s3706b compatible), or to clear it after configuring? I can 
> build and test patches on this device and send full dmesg or register dumps if 
> helpful.

Hello Renato,

currently I'm in a process of reworking the patchset as Dmitry requested.

Please check [1], if you see the unhandled part you need, feel free to add 
commit into the patchset which address your issue. We hang at Matrix [2], so 
feel free to come and say Hi :)

David


[1] https://codeberg.org/sdm845/linux/commits/branch/b4/synaptics-rmi4
[2] https://matrix.to/#/#sdm845:ixit.cz

> 
> Best regards,
> Renato
> 
> Dipl.-Ing. Renato Mandic
> 
> Harmsdorfgasse 38
> 
> 8010 Graz
> 
> Tel.: +43 664 300 6970
> 

