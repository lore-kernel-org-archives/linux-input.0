Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519885;
	b=OwCxyq9N4XeMencukKOmrQDN9m/SD16gkfyZd3wJiViFhvq3lksr5eAnfHuySxILUmQx
	 n3MggdCMSwPSEcfhan+XGjgUTfx5A8faW9detjKjUG8zQbQersAOta8TRWpiy9GWcRP/g
	 fOvMDleA/yubYi2uDD9/3akJKn7peCO4dbpEvllc2hiEtiFTV9Uy5yCYN108rRKDNjcP/
	 zuloZLkGSfIwaYMwXCqbzE1TUxgiN41AUxVtPAzL86o7vhuUfv5Y1990oeViNTaJCVOeo
	 z4mZzsxrdn8vbOUvKVaAfHqgtoXbHbyW7jMNn2s2FslbHDwkQJEmYDCVsBPBPu64eZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZdapKdrcgICVGu6E/YMWzjkMP8z7GIB+sCHeKnQnoYE=;
	b=4QlJXYZR2ndIBnAYSbVzP+bBFu3C+fDKu13Z9ZNbNZOS/ksq4+TBMrErw5oV9VYee3Ef
	 gKXWSTxLzu2I5WCFOmHjZRUhIvmUJ0Zk+OVpVuxvjx/lLCdKOFWvd3wUUnTQ99SNnbciN
	 GWxL8Z2Rh9AC2aqjJKmMzQAds4js2kGjXA+CCHX+nmC3TTiOE1rj4Z6wITUnJJhIXg7wP
	 A8sJCBBASBKS5oP5eF90YDsf0CceClVh+/74UxDf+LqOSdIT+VN79qO/L6uw+CVoUqiLy
	 MErM6naGKLijIFGuSFihtnH+DpxS+HbMvuwpfqd9JwcfOIwHWCPeeyT2e+iVlPhRKzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJwqsUR6;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278B4606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJwqsUR6
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso8379835c88.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519884; x=1799124684; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdapKdrcgICVGu6E/YMWzjkMP8z7GIB+sCHeKnQnoYE=;
        b=OJwqsUR6kybiREWopwb4ZivFdL9xCf5X0LJNPJjRR2juwCLIWe27OmB5XEDd6CebCx
         9/rBKTZhuLAIiOb5mfl0Q2J+i6uMJboGJKZAjf+rzvTJJ5DlUZKazldJJfnf7/csSzwh
         nSjj/5W1nRJ4RNSWhu2aG0uw5NU10IS2nVpcFJSwf0ADK4FpEPriMFdKKakU+smY+O+u
         1d5ZZ6w/attsqkWY65wjZV+wuDwl/O73Tq885FNCTd9SVR/16n1l0h42gqGnLPL3xT1B
         988xfl+DyD1QlngbPlcFHYEdokeJI15wz7hqGvoxHPtJzDSxE98/bUmC7JxwagWfGpPu
         vcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519884; x=1799124684;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdapKdrcgICVGu6E/YMWzjkMP8z7GIB+sCHeKnQnoYE=;
        b=wIF/MIjw6egsAuLhV0j7nIkYUKl4NzlOTvP/H0Iw3MW80l1aaMXM6c7sIKr//UEmGZ
         V28UjD/DxwEVawNsEyM8VN/1d2M8ICq1/sQ7ynWuMy3PoHdLJUsrrgqTG220w6oQXIk2
         LcXmSr9oDK/ylZiJJpwzCVeS1fqqEIkF5mkDNsBXNCKJYnalGgzRx6xm/wHqBRUH+itn
         neX7IrHF81aAW3GuQBUPjwLY2pAXBvAJZlNLs+yB6pNJYfAk2n14r6S9v0JPDMx0mdsD
         RGtPxgvLhBjFVZlwjJErlBMlBwqUG/gBk9CranRkcPfN3kmjpLYtVmFL6hf5Aua4+LVF
         +1rw==
X-Gm-Message-State: AB4q+uF6lYO2hBE6rUlTZbDh8xEoFhLAdwb1xYNOHQ4D8gkEbSzAGQYf
	7A7LwuqH10SJllu//DuWU7ohrLqoRmndt8peYAuzAzsE46u5UHyZoKJd
X-Gm-Gg: AZFdTZfbRH8AuZo6PTkIQQlFnQBGA7kkLEFOpTqBOkIKYFEp/IpvLsEITyPFbUKGfw5
	CSIrxcYjpUvX8WvN8pO/UaCa69BARCNnE+ZLMPexhx74Zsxqh6MRSnkDJUOUuPeWJCNCt/0V4do
	0CxSYXIrYDyjw/qwws1sxpqAfJtkgR2NtLKD5oc1rV4sa1Z8dU746m2UG1mCmjV0IjU5+DX+8Au
	bOBezrpWdYqUU3T5eS1uLg1hHSWDvjFqqfw5rx3cSNWsGxzXUl/3lqVMseioBYxDYNy1EdHO0Iv
	JWUCYBVHxonJE0m5FP+8cABYkpnKHg29xyqGr+BC2pg880nGqmXDEujbEVwFtxqCB85Ig9x/J3D
	XtjTk1tEC5ddMEt3YnhCTNY9y3+BIAq0nwOW5LmD/+giiVogNQhSe7adY0uQhREmvKDg1RYRqaG
	uGZpQ1zrkVy1rx3f3FPO7OY5/msejPYVi5w5ivX4U94vdX7eCZ/9srRX9xqCcziuW9ShOpaoSI3
	wGEL36p7TYMOt0g9VQt+iAESlUYUU0/7DLyTrnhmrtxJZR8RnP92yOpbETjeLhjlnOtSkJPXxRa
	sUfuw9pzx2a+HzedZmNN9aNP/Qt18MsL3EwmvUmoLmNM/33KiW4kP63IwteSMTOy+Pgvp6fN2Jh
	6365A5pZkhaZOH30g
X-Received: by 2002:a05:7023:e5d:10b0:1c4:b62b:d6d2 with SMTP id a92af1059eb24-1c9b81886acmr22756942c88.15.1798519884163;
        Mon, 28 Dec 2026 20:51:24 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm100176534c88.11.2026.12.28.20.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:51:22 -0800 (PST)
Date: Mon, 28 Dec 2026 20:51:20 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zhenao Chen <huocaijiasuo@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] Input: hideep - fix sysfs attribute permissions
Message-ID: <azM7VMNUg0s_mO3g@google.com>
References: <179851197644.15736.9001173463068956824@gmail.com>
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
In-Reply-To: <179851197644.15736.9001173463068956824@gmail.com>

On Tue, Dec 29, 2026 at 10:39:36AM +0800, Zhenao Chen wrote:
> The version and product_id sysfs attributes only provide a show
> callback, but they are declared with mode 0664, so they appear
> writable even though there is no store callback behind them.
> Declare them with mode 0444 to match their read-only nature.
> 
> The update_fw attribute only provides a store callback, but it is
> also declared with mode 0664. Declare it with mode 0200 so that it
> is write-only for the owner and not group-writable.
> 
> Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")
> Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>

Applied, thank you.

-- 
Dmitry
