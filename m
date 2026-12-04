Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419218;
	b=xJxqnouXleVIBnv0blpon0m5gUJ/7ekpeUxilu7VaWAo3aLr7wLHyLN+oMUc7QPzencf
	 X201v9eMHGU8De1laJofZ2c61Vwe6EUZlOMrsVN6EhCFR9sxOaEL/4PBDooAKImVlZF3o
	 BpO/7NJM0x27cvvqfR2Y/A9D1HaGBrN5mf8Dc597QBrEpsRkErjjIqVQs3oQDs+VR1eGT
	 vKs2o8vsXhwWx8ZA5HOwzSOZPbQB6lLmAQbBgo1Wjv4dDoyU605vX98r7IN+7OzLtMbqw
	 9G7HyvXJartyTXi1Jsx3s0XgTi8cGs0Jzwh/RGztMp0QShbE+abJDMm60QbmQMiUymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
	b=1eIuvH3pj59Ur0eByq58gX0j5OmFZ2OxYtsHM2vglPzmPIqXNp/c3evMH1REA62rneRY
	 94ossVRoDYwp8BuCl1D+7RC8o1IAN/6iFC/tmA3CpSzA6fihQ0qpojj0zG4+OCTANWggR
	 sPjbKOC0r01jXePtVXvVenEKIN8wspGYSSQnJ3YB8mzn5wUjGuGPTh+EjFWyygYXP0rBf
	 Z9gWW2RX4eWv+eQMsl/1nnVCIwcsl4qJXwY/E1g2nlVaggzSXwBFMqCB+ulSICpM2Jf5e
	 81lYa8dYNpIeowkIeeUkCCVD0Aa1PlF0imsulM673fhI+9cNs/+updVTxOvtaa0Y0NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVrcHTfg;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E99606A32D
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 21:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVrcHTfg
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f07a960666so14070375ad.1
        for <linux-input@vger.kernel.org>; Fri, 04 Dec 2026 13:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419217; x=1797024017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
        b=GVrcHTfg3NbRcpUTemojsyOR9ennv+rkXAFpf/7PiP6LjTN83W69ELiKJYGFL1NWdq
         Zj+Qg5D+8E+Wq+v67DwsurdKJTe2JBPXAPU5qJSvpjWu3acEYFJJg4H6mck9uETyAH+B
         dPcj1tj4pjZC7kCIOzF1ZqFy+CDy2UdSdiBtFVPDTl8rPHiJ6yxno4ueY/3CBrxIUoJ7
         691YHSSv8xQs3Yzb+Ot8zUM8JEm2WtcecnsDI2sMEW+kTpjBaAk4I79d5Y9B0+HB5UU5
         zwaQjt6JMSa8wpQvNiEgfbTmOphTaFpkGdLq1PjW0umCM+XAcsPNNzXKOVxMZiIpf6dt
         aJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419217; x=1797024017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
        b=qOHOIyjoMQtH1zLtKLKwNIuIgJXjJm83R8yQA22dBYNFsJqd6/Ta+mr1JDlz1y4vbz
         4dtz2itgXxxtm5ROn9ikXDAA90u15i2KWfJmFs3rOkzrzeAJrVUm1twTBoAruM5yjGpN
         /HY1CxRMWZKdK5Zwla55fSs7i0IgjiUuiaEa+KjLrMRfDD7ihigxhWtyLeNi7xJn1s39
         GROqwQ87kdyKxIkfufvah0T93CG9E4yp0SBZ1vystYXW/Vk2QKO5ZVo5D9buBc37kDso
         hFbLauIDUiW4ATBLN5BYhhiJkYFVp3QzSorvnuA5tHyKdfSAA8gZOSUNbxQfQQASrIGH
         tYyw==
X-Forwarded-Encrypted: i=1; AL+hErHkdZUSzF1pUofBD09RcamJQntb7yzeInDRPuLfo3QCTz41wOYmadxEophZmnDqqe9veC7a/S0GIOLkuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhkMNWfuo0pytAUu4eau5BsQvuGBLH15/lw7ySMd0pIq5zXChM
	0ZlG353zJNUJ7GgzEgq6VD+uDUrOrk0N4Vf7pVzc8I0F6eA6Wjr57XPk
X-Gm-Gg: AZFdTZc8Nl+RN676aLQLYNo0WIwKigJUuD6itKqLosYpHZ0FXXlXQtUEDx0UcAfl2Pu
	4Arw7GNO5WTykcDDNdjt9FsytjXIMs4plTU80U02XlNd1EPdN8jI4X+80yrl5IcgxaeY3yv29uY
	rgpS4qlmunBDLTiA5lkiikyGiCzLurYJ02maX1zr7z/vtTb3diWXZf4meoD14uPd5BvgvDwGbu/
	DdwMXQypQ0eoC2a48/GdBbfbWDng3v7zG3OlVTj/fWu6IUsejicjNyNWAdIZGuYbK+rW4pHGK0f
	cg/8jJ9C7O/HmgpQx4vS13U2mIQ7Lkm9ywudkhrifUsg3ijpUucQdNHuMvbVo/y8XA0Uk4/fomF
	JTMYWdTI7v99iIa2xT36y+vvv1qKe65otMSZY9FbnRSxj62FWfHISIaR3Ho+1GWkOMgA3rUaggU
	aAri2R+s/jt/tGv+y6U4hPC+veQ82ANmjVBaWb7ks4QfFRWbb6wH5ZeqqMvvlTX+RQi9r+qtF7/
	U8aGUgF9CNEHUqYYNsjTbDKoPdxEskvx06fZfI2aXmm7S054hCWhJEEeapt8Wau8Qm+eALhmNEN
	kQ5VmQ774vE7Pf83R9K5rd+4WBYEtmBjWOu1
X-Received: by 2002:a17:903:908:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f1b9eabbcbmr32135065ad.7.1796419217243;
        Fri, 04 Dec 2026 13:20:17 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967a2bsm18102185ad.68.2026.12.04.13.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:20:16 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 6/6] Input: aw86927 - stop playback over suspend, close and shutdown
Date: Sat,  5 Dec 2026 06:20:14 +0900
Message-ID: <20261204212014.1760-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261124045040.559317-7-xiaqinghuan@mail.ustc.edu.cn>
References: <20261124045040.559317-1-xiaqinghuan@mail.ustc.edu.cn> <20261124045040.559317-7-xiaqinghuan@mail.ustc.edu.cn>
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

On Tue, 24 Nov 2026 12:50:40 +0800, Qianhui Xu wrote:
> Park the chip in standby on suspend, refuse new effects while the device
> is closed or suspended, and assert reset on shutdown.

Tested v4 on a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with two AW86937,
on v7.3 with the whole series applied:

- a 5 s rumble on both motors stops when the device is closed after 1 s;
- a 10 s rumble stops when the system enters s2idle and does not come
  back after resume;
- short rumbles work on both motors before and after s2idle.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
