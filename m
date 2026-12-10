Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928048;
	b=p3CT9buDxd4GGjUuxer/ZHIAX9CzKm6Bd6JzBTBW2RiIMA/2t6Cg7YTIhcwi/Tw57mi3
	 DJt5ZCbDUUhKESCZNRbOgQdeUSugjITt1u4+aGx1d2typJM+eP0l1V0w1Xp/rrDMHoISK
	 gOWi/A2u4ASAeD+3YBlevOPI326Cz/jmssM3wqZVt/zCO9hclsFN+8NIRf4tEt52Df1JG
	 PyieKHUZYMN3LjJibvZRLibjxhGGBiBrgs1Uky2a5Zrqcvr78t2CXa29M0APkVJa/FMq+
	 NJdOOHbyd7Il8p/Vauc6zHDNiDmSKxB8XD/SefkeO+vCmoiLsA9ybKPClCpgyBJCuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fqgNK/R2Q+gr7OlWFqqVzgcYsR8LgWi+Vqwt69H85mY=;
	b=lZLNGyAs4PuHHjAIvRaGO1H837vYZS9zycrK/P+2EeVX0ejBC1rinm8GDbtw2Sa2DljJ
	 YBSvHlOVSSI7i0XW1VHNr1blL5zPzqNwEANCGFb6h70Z/MVqU8DhPMkQ6CplzLRTqrFbC
	 QujyNFdMI571OSwasnRKrlw2updJ/KpZesV6mHRZnDIsgAqeM9gOV+PdGax/Xll1t8raQ
	 nD9wUWopb9WsVdg9wrC1UrkOK8chYoP1O4QX+Mm8nWaj0RRxbsP7L2SPPnjqbnYlaMrX4
	 nrbuVuEVbU6WrkLHG6LSMNAVYYQTyJQfa3DpR8OEZ2UnJuDuVV/nRSd6n6KQXK8DAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFC7+mhf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BBB606A682;
	Thu, 10 Dec 2026 18:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFC7+mhf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18261F00A04;
	Thu, 10 Dec 2026 18:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928048;
	bh=fqgNK/R2Q+gr7OlWFqqVzgcYsR8LgWi+Vqwt69H85mY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFC7+mhffwhf0e1xWSKj/EESrZtVtj6b/C4PCb4aRK8GmLbTAj3pRYiXrWrGX55yQ
	 3124Zij5u8FlDgEIAKHxvgVXy9KYZvX77e4xEzbPkQCiW2qMGxtfa4oGr9F745+pLW
	 YyM+xVqF9C9GFHJ79S6yOkLpmujlQHQa9k3/dMMiPDkQZ9JrInDzSf8++0R4SUPrDw
	 l7ct6vp9zP7nbtX56JEWAnKBB3CfqXI2IwN1FAzDPRBcUk97mVkWQ0e59HOKROcOTw
	 LwPP58FGFX8Qevm3PSj+zzvWG1AnaFvns76F7BF6+Gnh34wecVHi5VanqiJNBPBuV+
	 ohF5Mv2Ziu7Xg==
From: Sasha Levin <sashal@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	=?UTF-8?q?Filipe=20La=C3=ADns?= <lains@riseup.net>,
	Bastien Nocera <hadess@hadess.net>,
	Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Viresh Kumar <vireshk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Kwok Kin Ming <kenkinming2002@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	bpf@vger.kernel.org,
	stable@vger.kernel.org,
	Jiri Kosina <jkosina@suse.com>,
	Peter Korsgaard <peter@korsgaard.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
Date: Thu, 10 Dec 2026 13:40:32 -0500
Message-ID: <2026-12-10-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <87tsklwiek.fsf@dell.be.48ers.dk>
References: <87tsklwiek.fsf@dell.be.48ers.dk>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> hid-generic 0003:0600:01CA.002D: Event data for report 125 was too short (1023 vs 31)
>
> On Debian 13 (v6.12.121) but NOT on Ubuntu 7.0.0-43 (which is 7.0.14
> based).
>
> Any ideas?

On 6.12, 6.6 and 6.1 the two HID fixes landed in the reverse order.
The June backport of
2c85c61d1332 ("HID: pass the buffer size to hid_report_raw_event")
went in first and kept the memset() of short reports. Then the October
backport of
0a3fe972a7cb ("HID: core: Mitigate potential OOB by removing bogus memset()")
(6.12.114, 6.6.160, 6.1.191) replaced that block with the hard -EINVAL
reject again. So hid_report_raw_event() on those trees drops short
reports that mainline, 7.3 and 6.18 still zero-pad, which is what you
are seeing.

Lee, Benjamin: could one of you send a fix-up for 6.12, 6.6 and 6.1
that brings hid_report_raw_event() back in line with mainline?

-- 
Thanks,
Sasha
