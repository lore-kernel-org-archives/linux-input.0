Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006724;
	b=RZ3BHwH3s2mzlD22opHu9XPXxl5nC0fGmqUh3wMH/XV+oWOP2xoU4qxzFwSD4oLTkbsM
	 HnoEIKaDEsHPqwWiUJX+xwISMnFlMGaQw2RGCjc5Rhb3svdwauOW5e3QPoE7DT4LDbUL0
	 OKONv0N2eEcLxGIdstWwaJM8V9luhYUZ+wkmWU+IbzKNXdoz6O/wT5/iokRM91m+dKNH/
	 BKHORdhq5Y7tGXctdYrJv2t7tAkn0cb2md5AySwwsTMP7IDpLVEmENkPwNy7em7gf/7+k
	 iHfE7GUkNbqV26iQOxo/jAc07waK9VgN+lA0YBvpmg2mzBH2Ks524QBhvh8rG8tvpFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006724;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=mWAC/UgMAdBe/7AlfY6bgZ27E5cpl/XAK42nHAvzDq4=;
	b=ILmu/XxRb/BgO19UELBwtBHk8iI/eM5331ZiGJnWyk4PhTklwmjyrPVFBww9rGXiA11b
	 IkvCZgkHxYSK+vZZJDB3dAlCifBorYP+g4jEtJZ5qMtQBWIQ/Hny0JDbCnlbw7K4G4Hd9
	 3J/wPLqgmkxKYHT3YYibeax4AT/XJawH7RGKmSCreaNQmE3lxRfi3s/cJI8+VtBvn+Y9o
	 FJN5fnlnIUDQiHPyXdreoACKvsFSeul7CB9tdITFiMc5Y+WooJ1w09OzjZp84vjXpXRU2
	 ActrKO+VPtqRJsfzYbPPRSyxJ6spDOGncpkBchz5KNDXtgMHX9m4jj4s4BBaouXqoxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ar7in2G+;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50BC606A31A;
	Wed, 23 Dec 2026 06:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ar7in2G+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=mWAC/UgMAdBe/7AlfY6bgZ27E5cpl/XAK42nHAvzDq4=; b=ar7in2G+n++DZ/Jt25BZOEzQf2
	BW/26W9aQPbTO+gouvCmuTzEhqE2EJHPF+LbZzzPvNbinrXRyE2MibuEWJRWBE8Z8mn347lf/z8YJ
	2ugGUsf+KqTUIo1hap5NeHjXB8ZM1KU3LL0+GfnLOiLFw/nJKgOv2U0cnsutOxSc0LZGKmzpsVtT1
	DhbtofdCVz5Vw2LFH2NQnte4a+//pmh/4HL/ABgeVgH/wSHe0cOBk9BmS3kHHgrLCmzzVwUh6AiUk
	Ah7HJpB3kzLv2bm3zrp+rRnH+HYGE2jA/mix80/0PsKcuR+jC1JybBp40b9yD6Vha0PTi1bg9Vp60
	E92sfHtw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xgFgE-0025lt-0C;
	Wed, 23 Dec 2026 06:18:30 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
    Xinpeng Sun <xinpeng.sun@intel.com>,
    Jiri Kosina <jikos@kernel.org>,
    Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org
Subject: Re: [PATCH v14 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Date: Wed, 23 Dec 2026 14:18:18 +0800
Message-ID: <1798006698.3.emfox@debian.org>
In-Reply-To: <SJ0PR11MB77040324506D46AA53E38719F427A@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261222083114.4-1-emfox@debian.org>
 <20261222083114.4-4-emfox@debian.org>
 <SJ0PR11MB77040324506D46AA53E38719F427A@SJ0PR11MB7704.namprd11.prod.outlook.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox

Hi Even,

Thanks for the review. I will go through the code again more carefully and
rework it along your suggestions. I expect to send the next revision after
the holidays.

Merry Christmas and Happy New Year!

Thanks,
Emfox
