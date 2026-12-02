Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180928;
	b=U1RiHf7ENdjUZ/3v9HRuoRPVk2xvAuFzPTBZq1hEyQvLpuCNjw1LUk1y8pJheBzY96JF
	 a/UsFPnEPnI8DckVtbm0HIBwR1AHWuriSJp33NquEGOxku+CnZ4j7mL2e4pVpn225bPQP
	 nOwc2BBefsM/l08J5dhPB+YU6CZEr8FnpjJ38bl7MoW0sp0rRRJzVXWUjZEgFRMO31XYw
	 9EhvILE4pz+i/SMBEzGNFiug60ygRaDuALc6hc8Jzxo1B8d+sHYfpP9DJbHZoRsgo1vBg
	 QPCtCECTAkaRCBYTbElf96DnXzsc37qOkqa14VGSGAW6O7aeLRVXHrNgvXuugDO6oEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180928;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=/37iGDdte6fGbml5H2zGKTniwrAQfmIFvjur3f3ZypE=;
	b=Dw/1VKgbwgCTp4oMDWO3TtmI58L/y7pMYMx1Mqd7DE/Yslzlgr1gQ8CfaTqHf6OCUpzD
	 n8fidD40ewnrkSDju1l37DfUXYhsdTZXW2Y0YCmDZEahy2eVYRcr5hdwut1KMvc0tC5dC
	 sUJR4P8Yd7nVqKZwTBtr5apZzZGHZyE2K7De/NPKxWW5feHQKU4bYDmL4PwLGbQaQpQ2R
	 GnVIHaVP0WaxhU+LoKoyKOGBhLSr+CMocCUVRtOllj4nC3SK3gThf2HFNYDCBmtLYN0I3
	 p5d/oW3F3KkNqtBwcFGzKPgrChXkLjH65pSz36Tw6Ya5TxTHnzqgU59I7WG1zrNurdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51122606A6A8;
	Wed,  2 Dec 2026 03:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A60B71F00926;
	Wed,  2 Dec 2026 03:08:47 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id EF16A182063; Wed, 02 Dec 2026 04:08:43 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Lee Jones <lee@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>, Geert Uytterhoeven <geert@kernel.org>
Cc: mfd@lists.linux.dev, linux-input@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Geert Uytterhoeven <geert+renesas@glider.be>
In-Reply-To: <cover.1795355432.git.geert+renesas@glider.be>
References: <cover.1795355432.git.geert+renesas@glider.be>
Subject: Re: (subset) [PATCH v2 0/4] Improve MFD_ASUS_TRANSFORMER_EC
 dependencies
Message-Id: <179618092396.51303.17360358618508855173.b4-ty@b4>
Date: Wed, 02 Dec 2026 04:08:43 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Sun, 22 Nov 2026 14:56:29 +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> 	Hi all,
> 
> This patch series improves dependencies for the MFD_ASUS_TRANSFORMER_EC
> MFD driver and its various subdrivers:
>   - The first patch adds a missing dependency for the MFD driver,
>   - The other patches enable compile-testing for the input, serio, and
>     battery subdrivers.
> 
> [...]

Applied, thanks!

[4/4] power: supply: Enable compile-testing for BATTERY_ASUS_TRANSFORMER_EC
      commit: cf23495790f995b041d7c713580508168c13906f

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

