Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795935067;
	b=30bUv5a9uAR3lUrWXc7vQCTcHZpdLjdUiLsoodpwBu3aX/IZTTEZXjzr+eQHuXlTLV0J
	 Qdtvw3UXI/WdseYcA5LYx8FnaEK1IrugdhYAN/gpl8o6E6fvR89S28iaGZlllYu2C7dRX
	 33qraLrbn3hUvyrI1rvgayohNS6HaIRMwIg2PddAd7aMH/ZHbHVnr0OERGcyni6WIy5G0
	 pUY8T70NCnJICzFpviep0v16ETunarSzl2sxlxN+Z1Siw444HFcPcaKAqR2eegKJOwZRx
	 dawo1eVvVg3g2FUt5NVZhMYe6NuRcuHjqfTo3ummcktBf+XI1zxzDb9Nf2yr4SBrb6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
	b=q/TpQEVzPAaeaBlLtY+FgCvP119gNk2Z56a5vsJjMK0sLyPg0QRzWKuDLh+sDmRegufY
	 o3NSEmQR/E4V9dkCmmSk9YjWxKupDJ+bzYuYKhQr2H/1+pBWSXa6sp0781YgQoyKGh4ja
	 h/v/Sq75g3OXD3q5J1pEqZX04Q9xCYdLJgbgzFabnnMVq66leUSerhwdhMKgd3RuW54lf
	 DllL3GLMYqXaTAiWqU+Zg60mRUCgl0pSaWGR3BGnEvPHjFIsW4k5119vr9a0R+c/NHIHN
	 /l5t8GL2p/dNJPnZ3pJfrtvM5cPSQ+TN4eoPdjrHaDZYIfjG56DemZmAd3gPc3bBwGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7Eta0P+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F52F606A325
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 06:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F52F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7Eta0P+
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so13656739eec.1
        for <linux-input@vger.kernel.org>; Sat, 28 Nov 2026 22:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795935066; cv=none;
        d=google.com; s=arc-20260327;
        b=CF1oJNL01N4xRGvBow69BAEtU23hdI5nip81pFrLhs1SPCOeEFIQzBjjXeub29t2tk
         qrBK/1tfbz4OvHVxehfqJOda9Mg6sgcgb5p9/txQycEpE3XHhP4+H/kaVLUnPX3Uep5x
         TGJvzJWuLAxDWkH0/M26LOQ8/dx870p7atTtmpKwon5JqK2Awl/8rMeoahqpoihDAvlx
         ZBdmQEp8JSEfVbn56E3UOI9w+v13St761V4gAPPhVRSD7ys4fcPtHc1N1xjQsF4/9+75
         NS8kvn2oXsZwz02EmKDi1QjoLhwD82hMQOCv5o0CLvbBZHEDrPKG45w2NW9TtifhfUhT
         zz7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        fh=c3ye+QwrASaTGAJ99zXmvYrlIFAhTJb1cdRORLRZkFY=;
        b=mSAaNnSrd4R0rPKqVYFxxGDjtiQHwt91W6bo2Dx25seUnRAqRCUwRzxaTbnrZ+Hjb1
         233KyDV1mX4yUXzGGSFErBX5IsRIehGrZR2sqo5RZVtlWKqvYCnkzlT5FRPuQwxEdlvD
         2GLHsAT4JzNOsfZob8pr+9V7LZ4FfpidKzslWugSCcFrUboCQJJrHNgoxnwHCuhSsmcx
         C/xj+fPdbCzt8qbSZ+oviacaSK+xl+VLsTkmQkiwr7cQLFUOYjNu33UXP18psfENw6zC
         agumwZ8w3Kdkiryg9OePwFabD3GSv4W73+dw3R3PehWgtokH071CMr25JTSIk2izBBLK
         vQLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795935066; x=1796539866; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=U7Eta0P+54UqIYP8PU8d40I7YknudoB538OptRBrqlsy1dSDkuRScxOqUiizuyacOu
         qqP/Xl11wa3s4ECtMRUXa6mw3ALm3rdj24ti4l8uo+IYH9qCqeljpcHCH/R1HfLbatAC
         DaCIJjD/CwRLHS9yvOXQw9vRUiNgy0sOqq/F3EdXfKocBeC6t8b3P5hJ59GJU+EZ+9Xv
         Xa1j3Oi3NVuVVD0pjmIfeWPdKF6aia2HsFhL4fF7p4QqTC24w8AbGbpNvN+WYTz77yiC
         S4RrgSkD8wN3N3qDuNks/bjtjlq2vtrg9+thqlaRTD+R6lNuGOakD5OW60/kTlPIuNcC
         mx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795935066; x=1796539866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=YxNgvwP0xAEgulqs4Femd3FqvtVHa6JvnRRVKBVw7zQa1fT+F7/Ec9lPpNhrYUTnlB
         bH40WkUpiUOanVLI73DatDwHRMRZDCwgNbC61mS1+P3Xj6cXRFgzV94AcF/VzeLgRQcz
         vUjZN5roZxkC0NfeXkHVIPPZUOG0+R34dLN2Jwwlceg/7D+an2uosdttXQZH0nmim4//
         rjnodUn/wtr9IcBKMsVVlloml9GvsWJywoAIZDrqc/qfpm/lwHiKQAtLRLOLghQh6Dst
         nolWPMJ+QpqPj97MU30R96o9i/R7QkHz4Wn+WstMAPQ4onceVbnFYVDePHeg0jONzmgG
         9wqA==
X-Gm-Message-State: APuU4Z/xReIN0RE3/Z52mbOLpROoOUpg/OIqJM/R+UMkcBJTwUT7pNhM
	lM+hksJedPGS1+ffIQqf5sAB8Nf2k/q1xYf7G85TfInFKfghINm5lcWZJYDfe8tr/RN43gziWuK
	u8I6GPK3hP305brvTr/7kPrPcsttm7Pk=
X-Gm-Gg: AZFdTZfVYMfJhAHLUGjqnPafPusOR95dH8yROcrCxQohzpdIWo/+b5d1cPwuEh9RYy+
	MndAJrtMBaU5XuN1Es4OdMa6MhAJKCDPhNfZqE7vSBIUs8YRgZw3acBbdgDBjwg37GcYsxOXCEF
	7bO29SSV+qF4RI0cY5sayp0BGAoD3M9zE61KFf4GYwPgl9M8DeaseEF42YXDlXqVTleqi8XiJHw
	3le4sQqWfRGjOw+UL8UTKLUh6jv1k8DGQcFuIx0Hp3OIdyRij+UNreCRrP/udK30voGq4Bu8f8f
	eaD+t2zyuGZQK1jzOzazUhGnWAlSh8pOc+vyEfMojA1o3rWn9tUNQ+LOYXXVMzsfQjxakBMyojP
	B+nVfg+duJKGTruLHtKYv8Yn6zbrW92W+bDwX
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id
 5a478bee46e88-3869a150409mr26456734eec.33.1795935066509; Sat, 28 Nov 2026
 22:51:06 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125072124.2997511-1-prasanth.r@lineo.co.jp> <8497d7101dc7524be91edbaa5a9face5@gmail.com>
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
From: Prasanth Ramesh <ragaprasanth@gmail.com>
Date: Sun, 29 Nov 2026 15:50:34 +0900
X-Gm-Features: Aa3M54q2FQJNN3q_psb_b3Q0MQlfvUpxHd3osF-qzEHeIEqR2QLsibhmNAFeyVY
Message-ID: <CAG7eodFoS8bihNBXPLJZKsbNiDNiho8OjWV2hciwVAB5UTOdZw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Input: clear the wake IRQ on unbind
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Support Opensource <support.opensource@diasemi.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	linux-pm@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Thanks for the suggestion.
Patch https://lore.kernel.org/all/20261128232509.3175087-1-ragaprasanth@gmail.com/

It checks dev->driver when the wake IRQ is attached, as you suggested,
so the PCI WAKE# IRQ is kept. With it, snvs_pwrkey and rtc-snvs rebind
on my Sabre-SD without driver changes.

Thanks,
Prasanth
