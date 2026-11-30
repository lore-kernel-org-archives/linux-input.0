Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055412;
	b=QtElY9bfDXmwLUhmeumSgJeLuGhlXl/D+1YQbLNB9QhEoO7dsyZXx5dILtduU7oqFZD0
	 TqQu/Te3goG0jbVaQcop79ew8Cp4hL8i90Dc36gmu0rle9rRU6UcGWN7+MvQ0A8KuSoqj
	 tB+P/fuNUf/segb5YB8TPKGT9daoPTvS9opHReRCjX6RT62OWCo/POyyShsrtJXiRaoFq
	 c0JUy6Nkxx+Gta2Etg+0MPEVzWQ/1oZdICkVOk4gRGjsEm/aGnYfz0vyLJFPy02TV/crN
	 ieTteHMemgPCNz93pjJdG5BATY9wDaUfPWGhqjz+WRxZspRsV6uDjXOw7Jg9l71x9NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
	b=4Im6BS4s/xZm05ELeW4qkDZx9LsKLofvFDadXZg9cGS7IdDmAvZJbrNuRaeDAaIWE9h5
	 FgaiNCQzkt9BolA5KI7NBmOvIsus282VvQCG5/TtxEn+IbpNXelrsNIcPq4O3WAWfoEFf
	 7v2dM2+2R/eWt9LN1f6O9ZYSgRYbBhk7Nv3+YL6vMJujfCqDy2hCZQEmNdmIHlG7MsiBU
	 Ci3hPxFdOInXOiP7mNem27UvyzNMR21smVWSsgIFD1da67GoHd/cfp8hHAeD/Nf0g1+hQ
	 jWKIUte1oKSM9X8BGUdJUSg6RsS25cmJhrN1JRYy/oRkeh8i5ZUv0hnWXVpiVI+QZsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549AF606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3adfed9a887so98190011fa.3
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 08:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055410; x=1796660210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=NmytAgLGADC/q0IDQP7ttOY0C31K2vtMtj//525xL/AICxxhWWs4rsAG/atQ2SLM0D
         CpDmVc5ditz+n9pA6NN3ut/yp9cAqS4hcgb7cxYvg3R4H+gHWoXeO7jSXN3MHaJGimxz
         ucr+AOG+Y/iwnU6HaPKlt6MKyAPWqee90mX9CFjpunxSV4+cYZADbRQ6n5mNmIYn28fS
         567l4aDC2gcVdi5O5RibT9a4eUIA/Avrho8oeWbTuPrGjVKff5MUVDX9dn40r5hAeGm3
         yqo8m1xd7vM0TKh18+KVwkyHuAVMVkHELIhDdFNSns/TAol9/tJBexMnzdmYCc0vAv1q
         3jEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055410; x=1796660210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=gmllsHqPausvsXiBtJN3IgxKTKxhUP0Pj2y/61It537pwDlwUvetrSGfDNOWnstbEV
         Dk2F5O9NI3Gf5KzwA1NrCqUAzrLUxoLLBjmprlP0xoDYIknCoPa94sq99WfLxyjxSUL6
         NLLJlh6HbHFRtDmMD9Pq9FuOcBhhQPSCts50b8XIoAigeP2M7IK2Jsp7YnVSxEGcCeFE
         d05oVFUBB7iURVZjn89P+ddBcR/3TxJw9H6vyIRm0JnRuYE40EXJcr9K3DXyzd4JrA7x
         w+B8agM3rHgpJki+H8oWWTIZr0GHKWwZqh7UrWf0J6Fi3lYmI/d9BH8ARPuLYJ63Mqcp
         uW7A==
X-Forwarded-Encrypted: i=1; AL+hErEgwYvQ3hjlXtndQG3FXD+QHaJfZSkCM2MTvHFfASYpODCXMHeSqbTDDjPATlzPUcYbygj8vXwZwlAtuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8cqmlK8yuQAeDG9/Um8385w2dwGmqW3cJLbyUe/jso8SJVVhNO
	Gj71nu/5Eew1lRkNosIRiovY9qZKzRB4lLRFbZ61VXqZ4WLu2eKv87JO
X-Gm-Gg: AZFdTZdvmzxJiGu3y92cVqmss4m7d3RpKrpMfhPRS7JsGjWdSL9nqGMANe0ITxnHvOg
	zQebSDdubed5xGUTYmDL+q61uI/I+BjyKgxY2eOBaB0Fi4Tzgi08+M890nTcJEipC0WBSl2N+3h
	LYw3MZxsbfWDciX32ZixothTXy6jkvtxYf06DUOWyRY+LG1HW6zsjMqxd4gIJgQVarGYb/uQPqQ
	N3moGgY/JXjpmxWHHtQUvPmCFOg9Dm09tzud4/XPRGQ7xgVk4j9CYyz6iDud1AtCbRdJ/vQZTw7
	cX/gwAOhxBoxHAOmo1nsxPnjO9USTv5tH7HQrukg5moMOdU/yYX4AEPr7sONbPe7phVUWkrvFFg
	GIReldr+xd/ziMLFgUAhZgFet9JnxfZ4oobWsEYj30We5KxvR3DjPx/gcMwbbzm6boLq9RNp2hq
	uFpAR+vmhNe/h4FRLapsIav7rOD7qFPHyf70PUD+NMoUQbQq3aOiHivQIfMKpm/FX0oXEldLbF6
	+ZRPyvvdFaP646jvyAZarLY7Sr3hKZYjsDHh1yVM+OhkcL0lUACG9c7DvZ09fTLpVNnii+Tq1uO
	Ze6AR7W7H/rkA5bLEk+/l8So72MldRUqHPMGrtfjSgEWLG7KHtXoHJGrPP0yjjFHcx5mjI0v7SD
	adOCFL+wee3cWl+RXNTFy0DSIPdlXhHk1iuj6P1RgfheLZ1LHIF7Wsz7vKeA0YWfcVriG79fkLb
	axbij8oSZEPu16sjBALMVXUAvEK7x3q2I=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83739731fa.5.1796055410290;
        Mon, 30 Nov 2026 08:16:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae804ee572sm85462171fa.10.2026.11.30.08.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:16:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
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
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:16:34 +0200
Message-ID: <20261130161634.1162156-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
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

On Mon, 30 Nov 2026 17:11:33 +0100, David Heidelberg wrote:
> but maybe that applies only to the pmi8998? [1]

On PM660 that bit does not exist. The driver writes 2, but the
register reads back 0. When I write 3, it reads back 1. So PM660 can
only do 400 or 800 mA.

I don't have a PMI8998 phone. Someone with one can check it by reading
0xc052 after the driver loads.
