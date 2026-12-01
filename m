Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126696;
	b=oSZ+bSb6LJOZHre9N2yMhc1YT9xXn1O7X87taPlgmcVUTbE4W5FrY16RrWxihRSmR3TN
	 G36KhPCmyEOYv9VbxjGMje0JBcS3VwmTa2JgY+GmUCzQ2t5yoREEhAXxIK7krKyLfZ1GS
	 dTyhi/1FzCSv1gLOiToMfoBGBSNUP/DagJg5LKu4mL08QAz+debMhxfwIoo6K7eiYQ1O/
	 k9igK+a45l3vCRMJbkknOAf/DEOx/iqKPnbVXt4riJheS+YCr4dczSVz6Bk1/JIYDUaTA
	 23NelcoFm0TV54ow3fyyXY4sNlmeVwSXqRvtpMj/I+Bn+Y9mmnrEhO5lDc7z4ku2rrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126696;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=4ZG17tNM4EKdKIRwVt0+XOWVQSWw790cubwtp017VAs=;
	b=J8hjU9ofS5z3V/woJSAaJlvggfHbws1kZM3loY8b5WqPY299Fv7SIesnKoYPL63lG4Jp
	 rtRJeJj3exPDm5BLVaxhgeLqSWozzWdam/tihqL6peo/530jXenFrOHbxf0V1En/BZpLA
	 yQVmpQZuawounL/7l3J32XA1Dnp/XuCCXUturnpsfPFUNPdbk8PhZxT5AOclggyE6tYyB
	 1sXaV5yQin0sKgiw7SfbUbTF2QDGQptkB94bUAU9KV+i0+iYazndg04730mTLvkAn0r/Z
	 i4wmn74nWLspo/nHXDM1/W6MkQIf5ZC/8fE+O7n12kU49yjzSparmNfJVdnfsThoBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WTQyme/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089EE606A327;
	Tue,  1 Dec 2026 12:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTQyme/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3E61F000C1;
	Tue,  1 Dec 2026 12:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126695;
	bh=4ZG17tNM4EKdKIRwVt0+XOWVQSWw790cubwtp017VAs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=WTQyme/kd9C9ogZbBFwXY/Ww2CVHMO4vxXvYWW6Hx2Oc2UCXTmA5QRQaMXbgNnpgB
	 MCGVBDSFRlOqheY+M6xTdogP3cv0grShHI6LknntUhJcpUWhIB+9mOG6uHm1xOvRAt
	 DYK993hwPtfBfTMIHBqVtUC+DFYx6jzo4+km6WpkEyqRte49m/XPOOexIbomnMM3O1
	 DxGMKLXxVllvzKuHBgNXElpEqafJQotmXBaXv92zLwAVIRCMr0McwhE6N1y51KWN4A
	 t03zB1li43xvA36Q23ri7Nypk4E6WGnYMNgLqDqHUONjd0vJzjfvTg4b1Vi0CLYX00
	 TgVfcY1WGyjXg==
Date: Tue, 1 Dec 2026 13:04:53 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Tristan Madani <tristmd@gmail.com>
cc: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, 
    Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
    Mark Pearson <mpearson-lenovo@squebb.ca>, linux-input@vger.kernel.org, 
    stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v3 0/2] HID: intel-thc-hid: validate ACPI buffer
 lengths
In-Reply-To: <20261029141037.2655603-1-tristmd@gmail.com>
Message-ID: <416482o0-9o5o-2478-90np-r1p96390pn06@xreary.bet>
References: <20261029141037.2655603-1-tristmd@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 29 Oct 2026, Tristan Madani wrote:

> From: Tristan Madani <tristan@talencesecurity.com>
> 
> The QuickSPI and QuickI2C ACPI helper functions copy firmware-returned
> buffers without verifying their length.  This series adds buf_size
> parameters and overflow checks.

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

