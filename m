Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272727;
	b=vnLURKYOFapD3n7clGkqptr8cGh3NpjWhTfUzJkV14CLGHc2bhiVmsdUJFvONegwmDCL
	 o/bBSgBHK2W398u3+np29QALt7MN5pyRVV0K5Hz41Hexl992wkylI1HNGLAvM9/QeOSqX
	 0t/y53BdnjO40H0om1rB64xiZhFNlxuBR2GKjahu4b+s3h2axQ14oItdrSuoce7q3cXYc
	 IcfKlRHht2z/UX22kVZIDMpAF80nkwndLpZ3MzcyOarolS9CmLG3OT0AcGOtDqeiYMfRg
	 +DoRoTFlG0/JC31ENisyKxP2dt6yraHmQc9uLHALD5BN7ZA+27sTR4f9f/wbj3zIfeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
	b=qim9Wg7vM4AtwQRpExb67mVuV45gD3+Noblh92pAmaaZMGw50Q0kZwartTAodxCQT9KW
	 Kox9TD0H6ZAU74Qv/QhzX/GSpcgvDu3fiZcbz9JpcWaZCCjZa5nXd8Sn54T/KEVSGP9x7
	 kWFRfKKX0qlZ6O3EazUzFvhl58WnO47J3MAu+4roPqFEJiN3EZluso2nReqHOzlzWpUWr
	 6VgazuYuUFnkpZQhtOWYg7m62967zio3QATZlWHmGtuLAFpUHzZsdZBjKDAddt3lWTZCs
	 DXZEKTSHX5Gj5a2wiooyV1b+cT+DLcpAFX/z4Gu3GdJkPBV9gr4NL+j+7uwNdqXz51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djg9Ytvy;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E68606A322
	for <linux-csky@vger.kernel.org>; Mon, 14 Dec 2026 18:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E68606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djg9Ytvy
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so16828135ad.0
        for <linux-csky@vger.kernel.org>; Mon, 14 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272726; x=1797877526; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=Djg9YtvyCibzjlpdXaxtdeCc1Ef4IymDDXSg26MgFijbX5zUlqyJzSmDTIJ/wWek+w
         WecHiomGaYN4BiZuXsdONh+yeyzbUO3v5IQgN+W/9FfMTKcgSKi9NbnTv/lLxHbn4uaE
         fekzZOQ2IiKxsXPTcTUt4xmBpR7fHdWvVdVtJ8U0B1c735ScwP5H0R/TYsoxku8FvR+6
         pNIWfR6D0mKE0lXBK4u0p12YGQnZMgwoLBcL5UNUDtPP5/Z6yv0ZOUVQwXzNVd651jW1
         zHQiwegwKCN7AXi7KrD2YykUrqvmNRBnzKww4rmCxoekf4GEn9XnVBZbYsys9JVWzpVK
         GQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272726; x=1797877526;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=bn9mqVUjiu6yC4Gc/wuxctqdsHmnpQ++tc2iS82nbyqVIfr0uItBoDq9BxfUq5X/eI
         tOExYPrfPToc4O/SixvTkN9WOAdR8fT4HmawN0hFkFkFyqrBdQdIGbkp3gvtvil8JM5s
         008+Fv+zWAeQ0rfJyOus5J/425Mq/E5BxV5GcBGvyBi3feQS73x5DDD/jpgN+RhDRjfN
         E/9xgYEQ+sQhJppPWMaceKMeJjKWoPCJrJEBwBwYyM+CspcVZA3Mj+M7f1UxX1bPNZq0
         f013zd+NfBc+eK9e/X4fr5+em+jjwZwNpzwQolV3ZGvxtALPP1SBCVNXYvwtLD/84S68
         k70g==
X-Forwarded-Encrypted: i=1; AL+hErGTCKkhRzLcz+TanB1ptJ9p8pw+QJfSdUthg1aBOInIlLYwRjVKtOqAax4S0YyeZL3UAx/jhGlJP7Jr@vger.kernel.org
X-Gm-Message-State: APuU4Z9cbqfi1qYzxcsnx0KBbhonU+xg9hT8k82jdn6X087ETBgh7f4S
	BR+IcYrZ9DYclEa2L73UEma80vULGCRUHcWIlWudhdZ1f34gkIkOs90o
X-Gm-Gg: AZFdTZcSpttc0C+Zo+S1qeEQrWIaFkU5T4b6CJYjj3tSJPb8KLyUkiBrJqyCsmCC8Uh
	uumjoA2ARzsCRhPEOFeFQk1iRX5lxFFX8mQfih2FKtxbCUuECjmRG2AmasIOj8b4P4YL665rbtK
	JQa8+BmVpvMxOGuKf3sdvTpuIEojeTjZ44+ZYblCrObCmBVwKHVOFbqnezQNLQH/m/GGLWbzQNI
	iAKVuOR04EcVW4Nl+CFPRQD1jkJGlZNRg7bwlIbwC+NnrOYFRkEngMaJWkdEgewSNRVOP8kkaGq
	w63Ll8akj263y0QBhsEj1i7Ex8bgYFjJssEj0CfHDzlMqGt2MsLok7t17KzhqSiPlBClNIJUtkJ
	8SeiiwJXPXXtArU/ZvzU6Pv9DsaVJID94s3do/LIJhjxUUYK4jmBoBPHFJUZsSX2YxKCLy3fEiA
	Dfks0kXi4oU7tJi49KDUNBen9Npl9ghFNt2JxNf8wxHaSoy45M+8w1ChtO4z8oPX3gObDVZCYoN
	HZGliukqvjnFlyk+cIpBtGURYDz00RztcLQBIBwI96GNiXBBuA7jPivpjd5zZHmBd+weD2a0jCj
	6UT3mSk6BHm3ykrE15e/UXlOn06CB5+WNEL2fdDrop8T/qQ2/R5JQ1cJzn5QyN8pQcQcV++S8Px
	jyLD1WLro6clm6EPcIX2uRjXVbTV+dR7Q3ZJJegcD2XonI77sEqV5lQxzKaoz2w==
X-Received: by 2002:a05:6a21:2d98:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-42341815de5mr6873212637.43.1797272725864;
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub
 access pattern at boot
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156668.65.8932680672245043091.b4-reply@b4>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Ard Biesheuvel <ardb@kernel.org>, 
 bpf@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 Eric Curtin <eric.curtin@docker.com>, 
 Greg Marsden <greg.marsden@oracle.com>, Guo Ren <guoren@kernel.org>, 
 Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Miroslav Benes <mbenes@suse.cz>, Matthias Brugger <mbrugger@suse.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Ryan Roberts <ryan.roberts@arm.com>, SJ Park <sj@kernel.org>, 
 Vlastimil Babka <vbabka@suse.cz>, Will Deacon <will@kernel.org>
In-Reply-To: <20261201015240.1017259-35-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: b4 0.16.0

Hi Eric and Ryan,

On Tue, 01 Dec 2026 01:52:06 +0000 Eric Curtin wrote:

> Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
> plain initialiser for a fixed page size and otherwise fills it in once
> the page size is known at boot.

The DAMON change looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
