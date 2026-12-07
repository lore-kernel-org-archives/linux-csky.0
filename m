Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674709;
	b=PqkHvbaYS7xIojFeJ7E6Fj7UJv0NXaJKc4F4mjxT5Yai2zs5DyU7ogyM+PLruWTwbiAh
	 SEx5bbTxsnstisTgwTq0BJ8W2woW0bsdthgUZYDV2eMoHzYL3lmgXjw3zWIzQSSF8AHSd
	 GeRQNCL7D0TT7QzCFy0NjDJjQdwHZTZMxIbAYA+fj+8A/w7Y4QLFcu7hY6S9IdebRoplR
	 8wWjixOEtw+VqqkuvFuMZCTGEKnhtkKnLCl2sNv2E7+wfnQm4litDLAMItaIKMonYpnX0
	 wYnJd+OD893rCtpb7FJAbz3CyFtdX8qgAVmJ93CTxfyIz9MiSiVk/gmeUo8wi3HVoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LF78wO7fuuPfe4nA0P1ocOu/NKKf17nInjJb7mzB6aY=;
	b=Qz7tV+jmozKpM50hMDk79aXO3GvZqN8lcen0KIcqdcC2i5Bgg3pQvw7jze8P25NM5FFV
	 PlXZxVl9NArjACXNzoaR7zVPoMwiXL2tDa3fjiwoxdSx2QanrG1PuBnsv5RayrrVVty0B
	 K429xn+tK6GbBUbTIpXlO93aL6oS0RBFfG1cxgALX3Oap8f7F5wLvHunaqbUSah3nXKvZ
	 /Bn+3ph0GPYekRoXzHi/enMoqc7Bc9C4Q2u7QOdl3tj23i/KP0+xgPrFDvP1hcjobcwDZ
	 5vIO3nLUCECsJFqb4/jrlZ7t2+J3vUWlUfL8bss9ArCcsouw9cdpGf2If4x861ltylA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgNeA6mJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F00606A31C;
	Mon,  7 Dec 2026 20:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgNeA6mJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBA881F00936;
	Mon,  7 Dec 2026 20:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674709;
	bh=LF78wO7fuuPfe4nA0P1ocOu/NKKf17nInjJb7mzB6aY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UgNeA6mJH6foqyukebAZZI+fv1q+virAeovQeglTr90QaALdBZ1O9Q9l3cNPsXo51
	 b8hefdWlntoqm0YLxfUWnSL3Aq9WyKR5rOz2K+h1FC9ib8bKNDlfDMNl+WB8PEi0uC
	 Hzi83V+7yeYkzVFbCaTq+t1To4961rV12WlH5aJi6YvAya645Saq440Daq0AB0ls2k
	 IV4V6DxW5o2ZGIfidDSm3uPkZMoJAWI/EM3sQwc4yiYtmZxWV07klT20goOiE/JGry
	 XurfoQB4Z350bw26Y7SsyaTAzWrir5aYr5A5B3tEEZlLeb0YmKb6KS2sxYdMjW0NI9
	 mhHyLoNtXgqGA==
Date: Mon, 7 Dec 2026 14:18:27 -0600
From: Rob Herring <robh@kernel.org>
To: Drew Fustini <fustini@kernel.org>
Cc: "GUO Ren (XuanTie)" <guoren@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Inochi Amaoto <inochiama@gmail.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <20261207201827.GA3027345-robh@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw0W2Zi9XcDYZ4MP@thelio>

On Sun, Nov 29, 2026 at 10:25:29PM -0800, Drew Fustini wrote:
> On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> 
> The commit message does not say why the thead compatible is deprecated.
> It seems a bit unusual to change the compatible that upstream dts is
> already using.

I am waiting for that answer. Generally changing compatibles is not 
acceptible.

Rob
