Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142403;
	b=zvTo7/z9xXVpUA6ufP/tdcikoHrDlV3twoQyGYyNn9mtvmKmuo/sbm797uor6K5PI6O+
	 s+dleBIeFXzmifL+yWjb67ERQbpyRONBRqxm80WmKQzsNA/C5p6qrsztcsfsyA1zs1Wza
	 W44FyVQLz67PlG8dad1CgaMVNXjbYi0xV4dWvbLQBT0130nvcsVcNfL0a55AfYveQihKR
	 nxXeLjWLaugurPWESGmHrodnHUD5jLlboz/fQ+nAZ54HJkYeb6sHWfmrEJeVJ3xx2sG58
	 uU5xoBZ7AM3RPIL/RLrGsR7udq83Tv758n5XS1V1Jpj0M4zzOrCD7WjH/YcxCuf5A5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GOFP1JOsaK8ADTFzH8MyTjP+VpDzGjq7TuZrr57GQww=;
	b=xsQLlQAin/l8VjQypTirRc2m5i01xB5aYtWyllYvftTYIsbwawwAm/bczfukuY+D/vdJ
	 +pImZr5LTPbQmrEpB9+byOdz3l1rJnVqOzgod0tVUOPq10SfdwCOtmgpGCawiGYu77J0J
	 5E9f6sPK47dDKH1/uJY2SHGm+IRadGoRCMWbxO1Y/ngyYMvGAncJatiTghSRqSQKOr8cp
	 CrFoWwgMobjoLrDhkpoCNKXLNJOr1VOdGvN00RB5Mx0vUjLqp75ywmoFyHPuM3Py2NzAd
	 f0FvjG0TZ7ioeB6UK+To78OZ/GTr11s9Q6kbl1SaxYCliGjxOxRd+ibyOstxkxCbLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoaMmHYP;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82582606A327
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 06:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82582606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoaMmHYP
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1878649c88.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142402; x=1797747202; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GOFP1JOsaK8ADTFzH8MyTjP+VpDzGjq7TuZrr57GQww=;
        b=yoaMmHYPOjSaYVtmhGfPyRa2sOdaPeRnWKxLVWDvUrLvoPd7cs+wDSgUS1iZa0xBRy
         wv11a9DiW7P+1DzorFP7SH0W4y6iK4YoIxkvjJB2NZhDGKRR5PzGDmbh+L8Qau4/8PWI
         0i6Oxjtuz5RZUe39pxvmsWt8IcAdEetSX2Ag1F616+MhHMgtZoqIBgJkmyRrT80BlyHC
         0oIfzchVXXMdUvDzHHxONGWFdFgUXcPc5Unr7xL3gfdROZYNVgueUljh85Wws3kDFgj+
         GRvY3M+lrwUjF3yQkVS6/ZSYk6llqkLBzf35HEuNp5ogTbbweRCp8+WDaZr2cgqQv7CL
         jk/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142403; x=1797747203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GOFP1JOsaK8ADTFzH8MyTjP+VpDzGjq7TuZrr57GQww=;
        b=iXd9wyVd+MEcA+dcH1jB9MGJkFyUzXPjOW+s+KvSQaykB4OnF6snaC0jUoMlIMOoRs
         rh21v2CfU5cM0b8lcznGrcwbrVhgvJHtf6Hm45Qx0h+n0PLSHGWomogmdWai8rl3f6pM
         mX91cSorbN683GI4efOqcUuHMMQ5eFFvSL+E/ZfGJ+ZhVCuu3muXnRtWv8xbsvCRJEka
         eN1BpCLcl3cBXox9uiT43dO7il7opYNu3NZKvRyzJUrIGFOOzmT2xxLI96thowJtaHz5
         7Kj8h720/UHZM1p+aNVsE2mjnOOgkqgc3YyBx/680Zob0z281lZyM4GHpaBnW8epRVxC
         R1xw==
X-Forwarded-Encrypted: i=1; AL+hErEWRaHyToov7rIIw7xIXqB4F9Qcaso1rk4zmBKoS0zDEMNWvIqCkfYwpnvzjppKpzPHIYRRow8Pu+8M1g==@vger.kernel.org
X-Gm-Message-State: APuU4Z868LRm/Hu278SENv64sZY9zLfM84fSK2XEkltG7b5W96GPrknj
	txjOQyPeBaARPtG3PjDIrttl6MoqwCCvZ6A0iOH7QZVUY8AXWfA2eaGX
X-Gm-Gg: AZFdTZcEBdYceWWLAOtbTbU1Rm6nz8mp7041eGxoBt6kOY65ZyO483GgTGLp5QKZKMe
	2Hv53QNqwBjomokQT5v0RQbHuek9QIbG3uq3mdb1wBwx/4gholNVwbnufeLYti/Z3/nP6p3oC8S
	jxSJtSB4szjVg4v3SeaWkeqCEK7rb92unyDn0uX9hlVVQ9rp9XO7HYP8yx7HDUkgvsBnUnxY2x1
	S/0fDFb8w+dAjkee0/Bf8onmF8Hp+sC79I18MRtFDZy3qornbAKSh/YCWNuj3VS0oulknex5Ja8
	kS+j2ozLf2wSgTMQsuMGMXZe06qGVVgbTQqEiUM81wvkxLc/NkYJPoD8IQYaTRQY06sNgej/U+I
	ZpoaKRrXgT2++Ym8T7dZOKt32L4A7GJQ2+jupzxW6TZHju3P7o7b3YMdBvoVOA4TSrs1rcj9xPw
	D2KfGTl4/4zBMGgbwRr4ZFQ9Wc5SvywnrFH5IX48XnpfFFMuHvyaLZ54tHQGNQ6iN8sGZfkRYSB
	jWgawP2/izquB0NS79sKYV6H6CoP8Ekua117j/lgsebBEqcn13xuV+gudWXYbS/I7oRjmX80SCW
	L0ILK9omkt3V7MMuI39SEUhnJquAhxLAHcVxDnxHilzkE38t9hLw0Q3//7x+nSxgA+VT8mI=
X-Received: by 2002:a05:7022:b198:20b0:143:3c9f:10a6 with SMTP id a92af1059eb24-1b621a3cd69mr2335032c88.4.1797142402526;
        Sat, 12 Dec 2026 22:13:22 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm12114068c88.10.2026.12.12.22.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:13:22 -0800 (PST)
Date: Sat, 12 Dec 2026 22:13:19 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, linux-input@vger.kernel.org, 
	Rey Sky <2649730335git@gmail.com>, stable@kernel.org, zhanjun@uniontech.com, 
	Mingcong Bai <jeffbai@aosc.io>, Kexy Biscuit <kexybiscuit@aosc.io>, kernel@uniontech.com, 
	Donglin Lyu <donglin_lyu@outlook.com>
Subject: Re: [PATCH v3] Input: atkbd - skip deactivate for all HONOR laptops
Message-ID: <ax43eg5lYjJHJcMu@google.com>
References: <20261208-honor-v3-1-a98dd1ba78e9@linux.dev>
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
In-Reply-To: <20261208-honor-v3-1-a98dd1ba78e9@linux.dev>

On Tue, Dec 08, 2026 at 11:47:03AM +0800, Cryolitia PukNgae wrote:
> Several HONOR laptops require the atkbd_deactivate_fixup quirk for
> their internal keyboards to work. In addition to the already quirked
> BCC-N, FMB-P and ZQC-P models, the same issue has now been reported
> on the XWC-P (HONOR MagicBook Pro 16 2026).
> 
> So far, no HONOR laptop has been found that does not require this
> quirk. Since deactivating the keyboard during probe is not strictly
> necessary, replace the model-specific HONOR entries with a single
> vendor-wide quirk instead of adding individual models as they are
> reported.
> 
> Fixes: 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd - do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID")
> Tested-by: Rey Sky <2649730335git@gmail.com> # XWC-P
> Cc: stable@kernel.org
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

Applied, thank you.

-- 
Dmitry
