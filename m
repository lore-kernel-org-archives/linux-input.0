Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639935;
	b=AIIisX2ZwFoUabAKkAofTBv0GPJsyRob2ti5dIexmBBcr8u/UhqbR6ju37+CiMlEL0bx
	 rkrvzrFT9oFrxb43tblQNk1I0d9AUgxyXivU8ZFzifNViBV76TIVd+qIvd8sUBTrjMnsG
	 IxOcJWFNKCTDmkq1yg5Lat4ggC59ityX1dfKY6KFeuEbuUNrCsw1ny0k2d9jsh9sAeyPS
	 qkKQtsADtyZ7qjQ3H5wdCkXf+UkVasmzyWEDnQ0F28pbdIH8P1nsbmg1XCsB7w5JBNfHm
	 ri6rRGIk4kDyPho9gizACR+H0kWACbBmpcbUV23hLkUy1uS/WCxYq1JRlHSaw6o2otA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
	b=LdMyUZy+R2Y/1iYT/BEO/w95xepi5ZsGRrApuv73Fl5EmnQ4SrDZU135qG5vvLI39Q/S
	 RhXcC/aFPP3XO/AL7wRwFQNgUVjGxLFp1LtP1XsVJemmLjRS9EEbdnVhdbIJpvF4CFmas
	 xawaLUovAtOqrvJhpueXW+OfxsYPjRxjdj34hk+UHha+X97nrovzpiepYT0p5cDMeP4iy
	 MfhzYRc6QouK2WpBe3rOgP/zGbGiSxR2dU4gS/nONjTwSCkLLoiw3+qXgNLhwvJx+1UwG
	 sm3Qtj5n6mu1I/YUPBML2h4hyhIxMbV2d0Alpm3bhpUkzz4xbm8bDtFyh+9PF4KTjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A81606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so24913161fa.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639933; x=1797244733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=AseNZ3+DPx4bOMgXkL9oIn6vw/NbsC1atwwDqd3ZUvnVvTptVEd1pxI4p1a6ASMzna
         vgizOn6x+F05kLac/suIrLh+by/mIUAKHvctMg0GnvEeBWfGcVEDDneNO4PGyAzhVZb7
         27p3OB91kKoTlleYNZLE6U5B8fZN1t8jsEZOyGUhafDqPTeuZOPUFST3vsjGGXWLeZxf
         /xEnk+0CrjzKHetQUOJTX85wq1kuXQgeP0vDp0AtSrze3nVgIIAwOPkjlmalt4EuxKFb
         dqCBDANqdVD/Zms7Pki2ipmuA8UI0qgJkt+3z58ms2ir1UXnh2HlDkDLlbCPA2A/mmon
         qlfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639933; x=1797244733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=UwzkjD87qnpyNhbwXC54JgDLTi5gIesh6MdHpGKmHU4BwnrHlKDySTW83bPPK+yM7k
         3aGgA3cQBV3GP5VtoJLAu3KiwKZHLZZyeSaYjRBpdiZ2bgbVFwOry7e0iIpwHH/1ZyG1
         CzH3hCP7+UAeImqZBewUDVVrGMnmvv9UGl5WC3v4klFkXteYmNEJuYeK1NQJz+WejeAT
         08/rE2cwhxh/koRu9NFH82QQBvIx0azoIBRjQx4OysXKPv2PofCybVs9qZr4iFHqC29K
         9Yj9flPMgXx2BYLgezECIMka2jEkhORHymBmCWnDzZa9SGagGMpm7CbIauHNEuIMGh9o
         4GBg==
X-Forwarded-Encrypted: i=1; AL+hErEGTxqZiTtUZtyCbksY1BvkknbiNKgv1uASJhhFmQFmeyXnrL+l5XMlGtvyb1xhJSPeuLLTPdYUcjfsdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBhyTdtVQiNSIydyBoN+pG6PGX4s3cB9aRWGLSWJmtmuMolg+5
	UNjlGlYuWAkuevXAu6RdsAmAWW5Wd9/m6elUkpragkNswZtWgjqhQoTC
X-Gm-Gg: AZFdTZeDFsBJRND+942H7ysYgwyw9wsrk6+GW8ly3TImexcFQioxquHhhjVULeBVihZ
	ReZNzmQAvJSoJOAekLu2D6xTC29N2b9B0MqLZIEmTOquNKqMhtxtxkazh1cOVo7QSk54kwrlnjd
	7YuFTCDFqQQ1yjvLxKeGGfICtmkYe2E2CCtnA1TQyHe92Vbi64pRVahgZ5/dCoKo5HIXeATIFwP
	lZ9Rms9Y/3AkKifd/2aeLo5jQfD3ghMPCNGQL6/YuVLqgLaGnsJPWHCIEbYugjNGNtfnAFBI9tN
	vH2xsBpQ5pGoYs1ZAb4ItsdAd1/uMVaeXRyRjXyE03Cu+w/oAEgsuFCKq4huyRdn3DnWq+ut9ST
	xQ4YiqkmjGxPb/eRLckgNonGJ2S8y9vt/LcyXylAMNbtZWGd15SRlOvgdlietfKJ0ZQJ/pv4JfY
	d7JyHcXLG3xe307pVyps51DXXXcHALMGcvFxslN1Q2n1u4q6sDyV5nL/YKff7TWm3uLDIpKzrN6
	vPfgYT8lhJnA+VYRV9fLCKWLK2Rdl8/B9sv5APyVt9FnAtmd6Man605FbNFlnP4sWxtNICoGFt0
	+ABcyU8xF5J5JmbNB+zwXjEbYPcxIh7nIXPH2sPUnLQQNT10Y2rcSwRIdNsWTbBRCPJEvWk3THc
	XBTkyANmdnZViXicHyQqKvZPjUzZ+aiL+4FKdxUx8417FIWxuQbrGGrMWNGitkcKWBEZWGENgLH
	cpZukzaH8lDiCYLYn7CY9wCR3TXaYOq+A=
X-Received: by 2002:a2e:a108:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3b0044a6e20mr23884541fa.23.1796639932815;
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm36476491fa.12.2026.12.07.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v9 03/10] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver
Date: Mon,  7 Dec 2026 12:38:45 +0200
Message-ID: <20261207103845.2548058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz> <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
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

On Mon, 07 Dec 2026 00:12:54 +0100, David Heidelberg wrote:
> Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver

I tested this on two more PM660 phones, using your codeberg branch from
just before the posting (754bfbc91644). The only difference from this
patch is the old name of the ERM property (qcom,play-rate-us instead of
qcom,drive-period-us). The driver was built out of tree for 7.3, with
devm_kzalloc() in place of devm_kzalloc_obj().

- Xiaomi Redmi Note 5 Pro (whyred), ERM: ILIM reads back 800 mA, the
  first play after boot works, and so do rumble, gain, 10 ms pulses and
  unloading the module while it plays.
- Xiaomi Mi 9 SE (grus), LRA: the same, in both auto-resonance modes.
  Auto-resonance locks within about 30 ms and never sets the error bit,
  and 10 ms and 15 ms pulses work.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Xiaomi Redmi Note 5 Pro ERM, Xiaomi Mi 9 SE LRA)
