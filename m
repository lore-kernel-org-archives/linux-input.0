Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344741;
	b=g//nA/treg4qysK7RnKVIDcO0FWJJbT6x9S8KE9ywo5bk1sFNp42XsfSx5/71J2wU14a
	 L9DQWTMkSo/QYXBGfL/ErV2al57D+k4YU0JbjFIqZk9yq02MY7a9OPTVih5CvoLCc0brC
	 0101kfphAC+JjEFtqrzAfBPKLtP4qkUgkNrI8JV94rCevwwMzR2Avzrmli22A3VKfFrZn
	 EVG8ZU7H7rElFSr0jbB301WPJDO5SLkLITO8kTmKVIGJeSHHvXBz4TRFTYYbOhAGp4YIC
	 G/8w2/i7giNipkGCUZbwxjhR+6TZBDuFS5ctJeACRrrnL+8+S6oTekIxU/HLUuyP2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8AsZWaxl23x/FH7nHfVtgbcPp3VpfGbIm8mRfdt2lFY=;
	b=VvJTHzGI8fjhJNiLYHIPWS7m269tkBfiiaD1FaECiCeoFdXwhWYcPsHY0B7B11z2JY2e
	 7UOryXQOO6s0mTQfvE0W0mDJZELw77Vu2LuBcyIw5G/jhw8j3mREHEjsVdfbxrZQ8XL+K
	 r4KXO6hz0M8LaKefqzXUfcEG8/NQ4de9HqhZP1GbVjzZinBpoBacj48nQKZGoNHNMBQY9
	 uufc6gbeIxH0hg1q57imcIelsbcYOkRXzZQ0b86552kaRWTDM08VPgkwO40NS3/ufobjW
	 coXXOhXejNQzzUqqnRtKZ/hb5NL4iaJSMs7a2JCUEwP8NWvkiQH2p2CxxW6R9mgG1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+4zGwpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974EB606A31A;
	Sun, 27 Dec 2026 04:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+4zGwpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA0C1F000D9;
	Sun, 27 Dec 2026 04:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344741;
	bh=8AsZWaxl23x/FH7nHfVtgbcPp3VpfGbIm8mRfdt2lFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+4zGwpfLKTrhfLKv68GOfmtFi+otx/uA8mqijLOzoN9LLGJhyACWozEMuz/ml5TN
	 s+6TCIcFYvSFbW5z2eSLTUNth98nHUc9sHYECgzJEVDCPFS/dAsKywD4FqwBR1uqTn
	 c3uCQx0nC+T1f5lgoDysU+FPoSid0owZ/NKeJYDRkoldcfLlYzYF3ZhJZgKceERQqP
	 E6MtTLn1bFIE509B5a5ChrGjiSFvLEFxO+O+dE+sQ2W3weKsv9ykB4lbQq2qYW7GRx
	 UL/CNT/WnTaREBSssYPyb/fF/ayvJfn1qCyStYaWeqGJzlZQfl2KKO5MEffcUyJLRE
	 WUB7n+fVD67xw==
Message-ID: <sashiko-outbox-289375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 37/48] mfd: qcom-spmi-pmic: Describe PM7325
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-37-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-37-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 04:12:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mfd: qcom-spmi-pmic: commit message split across Signed-off-by
  trailer
--

commit a9a2f6cdd2865cb211fcb87d0135e7ea674843c8
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> mfd: qcom-spmi-pmic: Describe PM7325 functions
>
> RB3 Gen 2 can't use the new bindings for PM7325, since the driver has no
> description of its functions.
>
> Add one, covering the GPIOs and the temperature alarm. They are located at
> different addresses compared to the older PMICs. The PMIC uses just one
> user ID, so its node is told apart from the existing bindings only by the
> lack of
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> #address-cells. All existing nodes have it.

[Severity: High]
Was the Signed-off-by trailer inserted in the middle of the last sentence?

Because "#address-cells." starts at column 0, git treated it as a comment
and placed Signed-off-by above it.  This breaks the trailer block and will
cause git to silently strip that line on amend or rebase.

Rewrapping the paragraph so "#address-cells." is not at column 0 and moving
Signed-off-by to the end after a blank line fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D37
