Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050895;
	b=iD7rbzGSmPnaOoJ/BWYGJTwecLj3MQwDCHV4LthUbzt7M17uKmU6pmqqLkkzzekYYqdm
	 TfW10DINPMZx+Q2H17223olzdrfsot9R+rMwLjkRsfMYDpyTfjA4XEfjxhtw0WmcEOmJS
	 Aw9qpXX7eR16z8YIM+XYLwa0VCoVqPAkxFgR5ryYkv1W7mGEuV7ldMsmLe9iHPGDaeVWC
	 tcjY0M4C6SgOCBmuUq8oDz+v4Qmlzkm7Ev+FQNr8jx31d8FJOJTc5hw6llMo7/P8XDLWX
	 3oyVP7nbQ3f1QX8snKlp1mVGYsMLBdx7oJfXrVlBuZnL2KruloYkWD5at4g6MqJuyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=apmXsCyURkmvMaGJS+bupWrDR/9V0c84vkTrPc9ZAWw=;
	b=w8ZFVW8lD0yZZVga+YHZzGjMCYarMwU6INWDC/M9GQgG2SuYiSzCRZ+9ovI04qgTm/tL
	 dXEu3W3f+JKbU4eqI85SDAAlDuPR04MmFMqG9PpU1205pVWXLOqufTKHvWEM5wFRNDfVZ
	 6ununtvZqOx165FhFgy/ywV2E1oV2aVJwFyGiA+QCf4nTV6aDlIXXwji1M0n//aYNc71o
	 c4QjQ+ClWoQMqq+zD4YgIzNd37QINZZdDWxWJ0UAFfuy6wCgapCwgFYKEn9KXJTzquJHU
	 we9jTxBORwyoqbWClvj7gQuLg7HeGoqNLMGrtm/kpqerpLvku6ydFgTnXQ+xvJLtybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuSmUja2;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEAB606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 18:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuSmUja2
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d60183f9so2056393c88.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 10:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050894; x=1798655694; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=apmXsCyURkmvMaGJS+bupWrDR/9V0c84vkTrPc9ZAWw=;
        b=EuSmUja2yY7G7cBiMXlOTn5I4Tvt66cinfSZCf0wjPNPlFPFV3LDe+6mcBOKiBgknS
         vrh2gfvUuKdGp9K0UlpgVAY0pnu28GZSD9Pui7ajDv2CrCla4kP8S/dxMLp5DmzQadfz
         +qrjTLT6Gl+q9n+7PlCIvFh/gePlDYfPIoqa3dt65EFdnG//jHKlC9+LeBAPjhj/HuAn
         CUa5Fk9kuTLkJXA1n71lwxcfXGlG+tcH9ugN+xpuZ8bbIRbhcrav+pATSSdMuY2pauuu
         p/uZB8Q/feTx0xlMA3FTnwtsZlRD72WX3BWqZHajJ4RuLK+ZlMN7yhPJrql+0Gfx+ULu
         HzsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050894; x=1798655694;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=apmXsCyURkmvMaGJS+bupWrDR/9V0c84vkTrPc9ZAWw=;
        b=k27JGt98AM2oRzyPsHLhKHTPjD8SZ0f85y2VpV8wotQRmNoXx4AMrJzvF330gJw5Cp
         J3aGM+Slw/wtg6fLzVXRN7KjmYcg3l7sAKDFX2tCJAax94A97eBSPN9n881+QlmIlKP2
         gbFvjMumRE7Xp49YRywl4P684VUHksyks8NV2D0zw9SPinAcZvn6dv/JT5pHIj2+u/42
         QDJVBAqIk36mgbZB0tDBv5a16aMDD1hA13mp3BK/EZK3Sqkm8heEWZlwxRXyZN5SJM0u
         6PR6OiEad00RkyKLaz5KjYNJCkDzBUK2jExZvY21TCdWwe99EIn6/1HuI8c9F5FUtjDk
         L2tw==
X-Forwarded-Encrypted: i=1; AL+hErHXRJFaYUIHVOHeK+4703eVvGRbb04pI3oDdmIoWb5HcU6LGQPpQ9qlpFAv3LLAASezvI3gmoMMEAukJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtCLjUwQ6h39hcgNER8NhlWYiYXvlzHMnFuVpbTvb58Wz/TtKG
	CAl091563z5Z5eaYVYx8gK0Ar2JXDNj0viEbuZeIg0H3ec127s5D9XZx
X-Gm-Gg: AZFdTZfI9+DMEd5gWJXZrqIXUS6oYfkNY3vfvodhWDbdNHxwGu4neCEInGOq3SiRSBV
	kFMvMODJhQySuEA4D8QM3VlU1ydX/SXdMjsdi1BX3Zb2JiSO6idKGSQkEpES4E0/bm/CP8lH5UA
	KXBSdGbky9PeNmq9hQnO/Y0O2poXvnbmBBIa9FBJRP//1a2XOmt15eSoE3X035Q9WC+OqbwMia5
	w6YIEJRm4BWDys+54mQ5oFJ+p4gEnxXK+8UAaQSPve0sSsxk3rpgb4gsVNfUJVmJVDhANj8L9I7
	SPdsYn2N31OEM6kscEQA0o+TKGMjD9q+94vMxBFeNRT+TW0ettQuVQZ47QUC7pq0WFJrO1gX55h
	biXCdo66uBwwKGPPIWLV5ZKQcRDkM+B0HTqNRDD+f3wAxgox7O4hUcG8IR2cCIEmT+EjszKLqzR
	KM2NhjZTQ8Vi3a+PCVGpVm8VtPvbnXIGjSIaEP3B1wYLZxFHM95e8CZdOuI9aZbX/ZhFE8jf666
	t1vHBMVTn8gZXuMNGGIM3RXAsVr49Hyx6NdHfRJv1TOfrOxyK5vgGvuPT1L995+xRI07Ff3s3j5
	G3pzfuk3+0tIbdbRPNC9v+VQaJVDVpcfRsyWl267Og+jLFoZKSk6Eux6bhkgXp6z/rmJ749ir+/
	s5gab1Rx7On6gwfwp6/KY8iysJ+RS5V4p86ED
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr5642614c88.13.1798050893837;
        Wed, 23 Dec 2026 10:34:53 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm47872427c88.8.2026.12.23.10.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:34:53 -0800 (PST)
Date: Wed, 23 Dec 2026 10:34:52 -0800
Message-ID: <f0255bf2ffa7ad6b212576b8437d6aef@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>,
	Adam Buchbinder <adam.buchbinder@gmail.com>,
	Christoph Fritz <chf.fritz@googlemail.com>,
	Dan Murphy <dmurphy@ti.com>,
	Dominic Cerquetti <binary1230@yahoo.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Franz Lehner <franz@caos.at>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	Hans de Goede <hansg@kernel.org>,
	Ivan Hawkes <blackhawk@ivanhawkes.com>,
	Jan Kratochvil <honza@jikos.cz>,
	Jeff LaBundy <jeff@labundy.com>,
	linux-input@vger.kernel.org,
	Marko Friedemann <mfr@bmx-chemnitz.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Oliver Schwartz <Oliver.Schwartz@gmx.de>,
	Pavel Rojtberg <rojtberg@gmail.com>,
	Steven Toth <steve@toth.demon.co.uk>
Subject: Re: [PATCH v4 0/5] Input: Fix work teardown, suspend, and SPI bounds bugs (batch 2)
In-Reply-To: <20261223152259.2165114-1-lee@kernel.org>
References: <20261223152259.2165114-1-lee@kernel.org>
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

Hi Lee,

On Wed, Dec 23, 2026 at 03:22:27PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
>
> This series fixes five remaining bugs across xpad, aw86927, drv2665,
> drv2667, and goodix_berlin_spi covering workqueue teardown, suspend and
> resume regulator/work synchronisation, and SPI transfer size bounds.
...
> Lee Jones (5):
>   Input: xpad - flush presence work on xpad360w_start_input() failure
>   Input: aw86927 - cancel play work and stop playback on unbind
>   Input: drv2665 - disable haptics work across suspend and resume
>   Input: drv2667 - disable haptics work across suspend and resume
>   Input: goodix_berlin_spi - validate SPI max transfer size

I applied the xpad and goodix_berlin_spi patches.

I am holding off on aw86927, drv2665, and drv2667 because all three are
working around the same gaps in ff-core and ff-memless: inhibiting or
suspending an input device does not stop ff-memless timers, and
erase_effect() still invokes playback after the device is no longer
ready.

I am working on untangling FF lifecycle in the core to stop playback on
inhibit and suspend and move sleepable playback into ff-memless. Once
that is in place these haptic drivers will drop their private workqueues
and suspend/unbind workarounds altogether, and the same fix will cover
the rest of the haptic drivers too.

Thanks.

-- 
Dmitry
