Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=ltFMrS6O/339+rRZNAc47KGs5uzZRuFWvQmXTDv4QxwAO5NI1N4R0Ym+ImZe5PfItHPw
	 rabtrkqLLNJ2uY+ThfZZDhZqSMub/CtAspiH69ehj6vI1fS6Ls1i2Em3gZ9eEcx4TZAxu
	 ojPKH22XReR/Yw12V84g4qEamRScbcxle+ZJX28tr/0gwLrnOEFKH/tzpUK5VC6N1hDTd
	 0ECH/DDUUn8ecGdEgUsHBvks5Z0hwyh1gCDf3UqMDtpcje2BrLoxeq7Q0zniJCoRKaxjN
	 wKdcSS9jSNTPzYeIgvY3XAB364HI1ldbCOm9Gcg2jYT4rlMGWqkq8iaSwc142IAKB1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=z0eA3CvxRkJCJFse500BCKJWpAy7ruUlmR4HIpNLcMFhqHQHiIRjUHwVtHzgNAqBRLov
	 e5/dm/79EXEqhgOS3NRiqvi9uq9zVNCg6T9rCnU9LIQY1PNSA+IWT8AwtEfzRsKK3KGTG
	 94vVxkYv+q/XL2Fdp5PEvoU3xZlv90dJEpoKrRov0XfklhM373KEERVldC7C6Mm351cvn
	 nqqCQUo3CYwE6A1v3uIQL/Mf3aC9dyuDueQQ0urAFFEN5LYNuE0ll0TSCg0ZkIBHtYl9F
	 nWLJlOwShu2V8Y8kuaVsMG0T87f+EzAJumy4BWDxJpWnhWb1VMeX65A+3Ey1P2/zRVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A3E606A321
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A3E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d59aa5d2so25644716d6.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=i5n3huBTyX2PpXKmznH0pR0SonB/i71BDWhCMDJUPE6n1tzP71yMoSiHCwCeDri2Lg
         tE1ScNpeLx0W3IYQGpEsCSWQ5j6Hzmp7FJdIBVUQnQw2yJm7etOaBP59znGOatnBaSyh
         6QHu4QWkEibvSxI5v632Dg/KnXwxIXzsyYYXCF4kXfVBFIl7i9tsOuuL5tU3YsdooCSq
         HO2RlSBEITsKIUFhesssH+0QK82Rp8qR1zF5TzC+++izLN96a9eJkSUiSgErfqCTt5/Q
         nVco0EKXglGOMzMDoZoDqLzGWu+GTUEOCDHotgB407tmjgJifbY8nahEQUTtz8WsDETO
         IK5g==
X-Forwarded-Encrypted: i=1; AL+hErF51Xa9vFqLtW2I0isp04FM1b+tN9he2FNBrXBJ8nlkbpYbIvkY/un3O1ba+nRnwwx4c5yqaqf7ERxM7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOAM4JjgkHAvebQ80CpFkq/8WwNPJlFQhVMjvsYLMNwxdn5/RT
	r0VFuJKuIPR8mRyrnAvvxs+VqIl0JYU+A0OCAvDgRq2P3jlaDa3hCGS/0A0BgWQ/cRo=
X-Gm-Gg: AZFdTZduJtW3ym1fYcQ34ixMPj3D3Mem3ZEXu7LiRHEuTKtGGGh24sD3Zxv7jrI8soA
	WJaYmLHWX06WXl1tNyIWt0kUBdiCddXq5UWzWIT0kq1C3X+orJ27mR6vawJ6oljTsdsjYPMfaXe
	z67v99UUzK+45YYhCbab9YgF6t+wLhcdYP2rvk+Bsd2eHkKXMv3ojCUfQBbfTgFaybEEcGzUv0l
	zm70q1PfuWmUoc77kNl99jXUrjjh39StoNb03rmChx5FF6uYew5l6N0I3LpGh7xaH6rcfuFiaXH
	Dkq/2/Eh6jWQug30P/LVz4L7bFAlj8p1u7dXVJIs/NskoHk2aRJtGrJT1+sRfuYUDKLlN+TFVHW
	lSaebl47v10SRWhLghpTHWfwHSvj+z2Z4+gFhqB7D025m7ijfeaUQu4Yo5hnT6f8l1joSSOKcPx
	u4vZyNktLou08Q/HmYaFtr9gz+QCwczBbCCcHeSGQnMQ+DK0xdD+/0iIOkArLwAMmMs8l4KKjmU
	GG0QHRa3R/Q9iLXraWjTTsjUEghrlOBSOCTUfFLXoRERSC0I7T9qu1B/zJZuJzefHnuuwIG5GZS
	eA5d+THXGAHa/SvTc6sDNZ5xgE0/H0KSTCeppPx08NfVW5k7bL94FIr6tOLV0n6whl7iEg9HsmK
	bi5B8SRxYCi0UEMiajoWvTfP1c3mU1ho=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
