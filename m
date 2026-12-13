Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198864;
	b=3mwctGu+84wiQ/Ex+g8kUPIN5DOaJp2exjfuPIsYl5xTkTnXtOFb6HMEnLiPI4IDi10U
	 3Sm2FZhVz6LvxySlonKJwT1BDZ/Eus5Q9y5NTobi+rw6Zg/UkuWd68Z0ro++JLYgj86EH
	 RwmRiVWklbVnL0ej5XEn9Xp3oQjRUExAV165gXBa1C8fPayCpj5jG+v/KB80ePYXirgsa
	 kTFgG0oMGUODGTvhMShBvsnzAkeUu16E6e1JjjRacVHlDLWqGCK8YI+MXiHNf7TO1i4Nd
	 P4wtTI3uwGE/PJI3pNbA205lsxkqNP5uX36Cwg2IfquhxFqizbez1Du7hzJ8vo7vZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198864;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=asSqnfMtNgXmAvGreD9t8XzNgYfF5qtzkHWvHvXKXnw=;
	b=fVRT/Ivh+oJjkHJO52IAfvtSS05TWDTAbVehy6U3RaA+TZQ9bLh9dguH8oQnrsbSwuOa
	 Gh1rNFLvFpVN7rSWyb0cAsa+vSyBrZPy9MtwmfH3U5pElwPT8X3TptXi4OllEbjkIDwBm
	 g8j1dkIrnZghTrnYHDhqFKMyzuqMHQctrnZju/42bUI6OLNLPJX9cW8Q8w/ycft61OYUz
	 0im6G3U9WhF9V7MY02pU0+2zOto5EL0Ww7pjBwUtwNICyCml3Sl+fKYCdiiB/6MsNpHw3
	 vn87fiRGal8B2YHIjCXrWLE/0YkywYz0js1lrfsmKZA+NT60aOXsvOkfCOI/WF+3qdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b="GQCV/dz/";
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C32C606A31D
	for <linux-csky@vger.kernel.org>; Sun, 13 Dec 2026 21:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C32C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=GQCV/dz/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:MIME-Version:
	Reply-To:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=asSqnfMtNgXmAvGreD9t8XzNgYfF5qtzkHWvHvXKXnw=; b=GQCV/dz/rKmg3wlc0yY9QLfnSE
	KG4pucJ8HlxQ8U+31SBWy/kD9UmVZVOWXsgcBBJRCwJzYvTRhrQ6ZSzVc31I7Rzge8ISlhw92q5op
	fnRPI569S5jXlRkggkja2jJNhlT4J6oKXsLFGYY/HR79VsQQnTYIBMMRwXi3VqDPqRfld4iDsrMjk
	z5x//X8TGl8NXOk1AKTpIlqzareAZpKtVvnuhrvGioU5vAQo0mqxoMfTlpUqpNj70nGsc3yZ55M8y
	mrbmr9lP6NmkNeTIPArBVXT2BbytiAtf+toWkytAk2M0a2gIB09JiUYut6jK/lqrlXVHZlXHbXaWw
	vbyhtBAg==;
Received: from [::1] (port=39970 helo=pf-012.whm.fr-par.scw.cloud)
	by pf-012.whm.fr-par.scw.cloud with esmtpa (Exim 4.100.3)
	(envelope-from <jeremy.jean@oss.cyber.gouv.fr>)
	id 1xcrWQ-0000000CoWI-3W6H;
	Sun, 13 Dec 2026 22:54:22 +0100
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:54:22 +0100
From: =?UTF-8?Q?J=C3=A9r=C3=A9my_Jean?= <jeremy.jean@oss.cyber.gouv.fr>
To: Guo Ren <guoren@kernel.org>
Cc: linux-csky@vger.kernel.org
Subject: Re: [PATCH] csky: ptrace: reload syscall handler after trace entry
In-Reply-To: <CAJF2gTRhLTRCiHBp8+rYRJzERtfp3exnOE_kyBANMskm207xog@mail.gmail.com>
References: <20260921194036.4157985-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <CAJF2gTTRw6tD4dMSvLQwWnEyHNo5pUjxLa7iiDADZtRzTgoERQ@mail.gmail.com>
 <25e38ed23152466a816842cae33195e0@oss.cyber.gouv.fr>
 <CAJF2gTRhLTRCiHBp8+rYRJzERtfp3exnOE_kyBANMskm207xog@mail.gmail.com>
User-Agent: Roundcube Webmail/1.7.7
Message-ID: <618950db9134221edb47b9747a78fbc6@oss.cyber.gouv.fr>
X-Sender: jeremy.jean@oss.cyber.gouv.fr
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Hello Guo Ren,

Sorry for the delayed answer.

> Please confirm:
> 
> https://github.com/c-sky/csky-linux/commit/0d7fa420485063231c72f20a9ef04ac8ac4122bf

This commit fixes the reported bypass, yet, could the
CONFIG_SECCOMP_FILTER guard maybe be dropped? Indeed, when filter
support is compiled out, the kernel still ignores ptrace syscall
rewrites right?

Regards,
Jérémy
