Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931633;
	b=gwpBleLmAYph0Gon8buUn7dPnM17gfQYT0O6hfiZiQ7HEilcKghhVDQ1F4dU9CCMvRMD
	 60zCUM+1QD+A65XW0m+CoG6gVdn4ypaINzyZanh3kBP7bUEbN/v1Zrtg0m/d9jIKxjtL+
	 kQQYdTM6DBBOoNf2QZUlmYqyH5QoAOyk+asptd8ZxVdfhFyUBZd9tQc0xZK7tvKbjZQ7E
	 lIpVAjbb1emsoiBsAiSYwXmVgG0SDFW5YinMOyKJreOpzbOioW49zzRSodth6pNPg9Vti
	 ypJ0JOuSnmzEEXxh6KduFuMtp+TBWe2BEQ8GByNk1EkDmpcmnNRAON2aFLdFSWyXAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
	b=pHUAIWl/jzUkZvM49Gk3l5Viwwb8Rm4ei3ABmzYL39FdEVtQ/xCG5H2eTTsBS4t2Xx7X
	 OWKQ2qgNf286WZ+Wpd6ks/Mm3Dty7Nnlz8PW7vkSW1xxtZvfhlgflu39XG8pUD/02OewX
	 zIAqIVhR55vGl/R0U7ZWCLjy+K2jbg/4s0nmWQP2o0sEQNwJWtbAqmciLxLd+Fg2vz+ei
	 XJuRdZZAwnQMsz8wn9AvwxS2Zkn+dMi60ZC/05kmsq6/CYAEKWAsKs3Gb0uHz4maZSKR6
	 iPf6a/CkMfs40vSqdjQuNkNSWGJLSWWE8+242YHWtbb8ZHKmCK9Vmat6lc8CCh7GS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD7D606A327
	for <linux-csky@vger.kernel.org>; Thu, 10 Dec 2026 19:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD7D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso80205f8f.3
        for <linux-csky@vger.kernel.org>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=ciYPxFhX1uUEBRBuAqQdEQNPIiU0e40Fsuz6yCKKG8z3tO9/wuo4QyD8nI+pu+vhoJ
         z3E+slZJBVwKJixamu3B+Xx3G+RMtvywnfBJblEB9SXlh9yCotSb39O/5XFugG5vRCzD
         fsi27cRe8pX7qEUajvW5CWufMAPWaDqA+DT4y+Jjauurpjqkj0wsAB2wJssTgdUhOr/1
         VFGbBxyg4oYvdoxSm4FPfikRMWlnXvq7Td+PPUom+cZCRi0lmo+RMEqDj8u+JxOMUVfL
         3sNdQSjJEMbkTHm021Ze+EHvhpvARmGzqmmrVAMJ3CbNL3ZVWNGWF0rhlZY9nTwqPm+f
         vvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=c2FdKPKFZsAQda56rif2ERicUKvoYZyxcaOD+l0RHEE4ygWfHVb2jkziLYnrPih5Rm
         rrwEXmwozBQ8E49LdZ7wAvgZ5C16x6X/ewL/6vG/OPlPGJGWGKOYKPOJwVx3f61Thb0L
         IsqjY2HMVeJ0D+Xi+wDxiVFVHFW3kg2mTOA+BxWIUwPAOyp1mC91G6Nyj/i57qqdzexM
         3bElM+uNLjIkrMEEu8JcmbLxSx/IMFpC7CSenGxUfIwvfxdP0Fmp/DCEe1pk7CEyB5Aw
         JM+UBPc4XaoQ2IvJGXykPy3+iHfRv93yrbLiHxEElOq1Ohcxo+fCpMUnoBKy8v4dRG0r
         uvsw==
X-Forwarded-Encrypted: i=1; AL+hErEAYr4/W6BqOUlqV4yCZG6+yDGptuioIYjng8wwj/NI9HsfU4iS8tDPNBRPZBRJrE+lQ8MbH9wZHKAR@vger.kernel.org
X-Gm-Message-State: AB4q+uH0LNUZb7BMBPrB3rvzr4dcTubRUREafXm+5KTtnq/pnFKCoZH5
	6AGWFxnRgHx1TcP4N5abZ2p/uxGZoPqIc1y1nQLSJ8CCUqYlnw0WH/jb
X-Gm-Gg: AZFdTZecPDYkdCnE/Mp6UZZN17fGfkEIMWNqu6rn+VFQefpg3x56cpxxeZ+qSqOqw99
	gQ0Wq+OXpxHcg9bc/4lvOdCqez9lUH+EKqffPyA6zXKMMuuwagsSoI6DiZTDudU2Hk5Qzi7mpXQ
	RMb0x/9D8BDkO6K5q9v+waKsEURFmzc5HalO7NsTceGziyLEr+Iv9SWVQPeAKR/IzBMCKTcOl9t
	cnCUywbcdRXfjPWTADt0K4brcVEcMfEjo4hU0qBFYqYbJi8l2GWJjcDnP8iRNVnf86Nj/6B21aL
	orIEhQLhPMJX9Q/kX/FzNr6eaGluAbS8c19U2fbrGyTWvjQ1xZ1cBlbgm8Q/notSZLWFjDIQChS
	mS4DEkqdMx2kWTQlCC0i13FVW5ZOuaiDeUm9jytsu/dEx0O6qNhCqxIcFq1EHacgz+uW2dGtq5R
	oJ2S2wOCD8M91xCdeGIGAIJuIY0u8MpQ8VpYJEwAoJO6IiTOCZAudaasxKXGagJ89t2JgB7mJGz
	kDq5RweSgMEQwLAIMaDAt8HpQRsiokRNUcl39OTs0t6LkBAdUBOKMnpwxJVtGwjGYE58sCgtRq1
	FJwL+fUBsIy/bUzVfpSAWjEdiKhQaBgfN/rE6SZERCX2zFkgWVdFrnsW2bwpnptbtK397SlUzsz
	943zTQaPryd0WUdmLDEo/ILNEIU3YrXO83cyo3WVub9L92fBzVUrgSQYNqM57bLjT+x7/3a6uAI
	54tz0590t6xizXJxA/kHAnNSPrc/lRk3YT4+5jAWR1zchypwOM2vzd+LQomLwe/KzbhpXWbPitq
	HkMkqz1PpAhzYHVLxV4uXkmNNni4QIi73SuzxWOdRrL+KWm+hd1q0zU
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 7. december 2026 ob 17:09:47 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
> needs the update bit set for new divider values to take effect. Set it
> in ccu_mp_set_rate() as well.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
> index 7cdb0eedc69b..e1407e439889 100644
> --- a/drivers/clk/sunxi-ng/ccu_mp.c
> +++ b/drivers/clk/sunxi-ng/ccu_mp.c
> @@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigne=
d long rate,
>  		reg |=3D ilog2(p) << cmp->p.shift;
>  	else
>  		reg |=3D (p - cmp->p.offset) << cmp->p.shift;
> +	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
> +		reg |=3D CCU_SUNXI_UPDATE_BIT;
> =20
>  	writel(reg, cmp->common.base + cmp->common.reg);
> =20
>=20
>=20




