Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443837;
	b=GtH8xtjuyvJX0FhXcFuWfgdBYpbowigqvOBdtrKjfjsRm4aAXQfTxq6FTT2WMPo9Jpw5
	 YiEpTBTdy52ZS7t7YralSgKXZVFxDgVb+roZACuBwzMldR/nVPtUHFuzuIff71mDd0YKu
	 X6UIsC9kP2tfpVCMpyTspNEbi++w7TD6vZFnZEHOi0Rx+9jdkpAm0e+mOqt51DxaZ/1C3
	 4qlWfMyly0WBLXLqD5hy6n2ay5zCurkRlqIw/af2W4oDcSjj3K/v70hn+IExCo6BJwv1J
	 Jp4kvjlfkvW4Dc0mWfYrK9zmtzhllHU8qfrkbpS9hLIl/wrT8ku16Icd45xEyJzUZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443837;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W+IPhVAJpcq98SrDckdbxzvS4IbsrNmXe8ueOsueiEs=;
	b=OWBlZQUB8Nk4OYTmHQ0d17J0AyarzhVkrcf6XYBUiR0j5U+hK2ZfOGYE4o13Z0FtZkj/
	 0CTR0DMx8IHRcKIZ5CrR0fAOB2KasDmCQtsSUSPxD1TDDTEN/3m72cz+gidx+kbWzua3n
	 R4MSLB1rTiAJgkLazTRSj117EBF8sr22r5uxr8OFQ59fkjWdd0+mS+UIAlb5Hdyp8DOlS
	 bKf3aKD1XheSO+vf/d16TK+tpnrQpqEpATkMRhu2Pax0Fulu6XAxx0aXfjoogoqOhzz6c
	 OSfQuuSAjmWVD27Gy8vUVS2W+XUsFbBR7Vu7dk3VQJEVOfTM3mqiQs7JiDgUTIYjd5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YreJPBzK;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F34F0606A31F;
	Mon, 28 Dec 2026 07:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YreJPBzK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=YreJPBzKYOnLKHbB7GRRG+1c+K5y7QDWhblqpglenIcPXcmX5xZ5dYBkXxXV44Ofcr/PjrHuiTjfh
	 bhl18XEp7R9Wn2RLAdrKNUMnTwC9oGQ3EzqED5AbZ9tKaikFIvHSgHRs4ZhRik5/ufmd8oO9heSe5S
	 0zad3RcrW0Eztixs=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b321337cd1-17ad8;
	Mon, 28 Dec 2026 15:43:52 +0800 (CST)
X-RM-TRANSID:2ee86b321337cd1-17ad8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b321335233-74d61;
	Mon, 28 Dec 2026 15:43:52 +0800 (CST)
X-RM-TRANSID:2ee76b321335233-74d61
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] Input: joystick: use scnprintf() for the device physical paths
Date: Mon, 28 Dec 2026 15:43:48 +0800
Message-ID: <20261228074348.1649-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <299bc05c5d95f0e8f18283ed43072af6@gmail.com>
References: <299bc05c5d95f0e8f18283ed43072af6@gmail.com>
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

Hi Dmitry,

> I folded patch 2/2 into this one, added stinger.c, and adjusted the
> commit description to mention serio->phys. Applied to my next branch,
> please take a look and let me know if I messed up.

I took a look at 26438f9d325; the fold looks right. sidewinder is in,
stinger.c is a good catch, and the updated description matches. No
issues from my side.

Thanks,
Aibing


