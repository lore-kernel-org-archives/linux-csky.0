Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836213;
	b=iYOR8XiMpQg4t65QHtwym28iOV7BX12oLgANo/dixfzal2HDLPJz1FRYdchA4ke9/ZdQ
	 3Ev7hY/vJ6RD58DsRhukFIe+vka1sxy2JE9+QTyHbs6aXqNDthSVc+UYiyPSpcwt/lLxx
	 BrwMsI59aT65gwhhF1KmV7L1x4pI5sZPGdob81884iX7qCPjTql+qTev/CleWbtMuHLPO
	 3KGHrBzTu68lieuTF1rrI+opfCB7ZMplFkAc11Y4JlL0Gqp0B5vY/E+hf6+JXxg0KY+IM
	 XDHQ6/6Pt4yPKBeKWwcMjk0pivb2cX0JlvgBXBSWPrtqhLAJ92hfBbtG/RKIU8wEhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836213;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5u4Tvw2KWUfPJLdAh6ey5cKYLjIe3AI6Eec1FM9kIDM=;
	b=iTcZqtWgAELWnNRn1cN5bLqOkbOoZau7Fu3yfZPDWAu+dk3RJzNZuTZQnFGdAe9x7818
	 LJK5Xv9J+yjWoYsz2nuKTaB4QlNgdiBqmHad3Gu5blmFcGzDXp/5W7OusQ726FhrzZ6o/
	 b0qfCHB0pL6VXsTo1KFaRlx3NrSP2/oCjfwGNI/X2nB7aGYn426aD+pCcGeei0u5S6+XG
	 sLCpnkO5A+T8rP9zKs4Q9LTXYSBlzV2u0EqlAiEhZAkoJs3iHcprCaNzEDft+izGJWlcl
	 Eyzl1BzeeC7fKWv9UVsP5OEaUb+KgfW8ZPEQ9lbNVkZfygD9+xrzODvUQoQLftHHLuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJ+tGVpJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD4B606A32D;
	Wed,  9 Dec 2026 17:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJ+tGVpJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BECC1F00936;
	Wed,  9 Dec 2026 17:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836212;
	bh=5u4Tvw2KWUfPJLdAh6ey5cKYLjIe3AI6Eec1FM9kIDM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KJ+tGVpJ0LxnNQGWKEX5DtXpVqQ+MlFTpeRIw9qmw1yhG5/IBhIRHl6+3ft484KGa
	 7GouqXts3vCxY/1jxYmDY5+T30V6CuZzA4pNVKLph6uVgbVyu/jZpk4gXBmAEWUEzx
	 +VevcThSCp0+lp8gricH+VFbHKDUb+fhXig2+2K/kwBI9JHtNE5jvfPRzfUGoVTqto
	 SFMcmtadKE5P4I/e/SV+NMrB48nDlFmp9+TH/mohtlYI+BsyuzsntzKI9XLESK783Z
	 xRG5LO8IO1k9AGf+kYNKI3xwC9fDUFwqW0c5pWhxA9Uxc0LS1qNlUeQsyuibbuS3Dy
	 NOa787HDdHtEg==
Date: Wed, 9 Dec 2026 11:10:09 -0600
From: Rob Herring <robh@kernel.org>
To: Guo Ren <guoren@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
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
Message-ID: <20261209171009.GB2241606-robh@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio>
 <20261207201827.GA3027345-robh@kernel.org>
 <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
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
In-Reply-To: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>

On Wed, Dec 09, 2026 at 02:56:32PM +0800, Guo Ren wrote:
> Hi Rob and Drew,
> 
> Thanks for the review, and sorry for not explaining the rationale in
> the commit message.
> 
> The proposed csky,c900-aclint-sswi compatible is intended to reflect
> the vendor attribution for the XuanTie IP. XuanTie is the RISC-V
> processor brand of C-SKY Microsystems Co., Ltd. C-SKY and T-Head are
> now separate companies, and the XuanTie brand and C9xx processor IP
> are under C-SKY. The relevant company information is available on the
> XuanTie website [1] [2].

We generally try to avoid brands being a vendor prefix.

> JEDEC JEP106AB also lists C-SKY Microsystems Co., Ltd. for
> manufacturer ID 0x5b7. This is the basis for using the csky prefix.
> See JEDEC JEP106AB [3].
> 
> The motivation is therefore vendor attribution; the patch does not
> describe a hardware change. By marking thead,c900-aclint-sswi as
> deprecated, I intended to prefer the C-SKY name for new device trees
> while retaining support for existing DTBs.

If we tried to track *current* companies (and marketing part 
names/numbers), it would be a mess. So we don't. You are stuck with the 
existing names. The names are nothing more than a GUID. Don't read more 
meaning into them.

For new stuff, go ahead and use the current marketing names (or not). 

Rob
