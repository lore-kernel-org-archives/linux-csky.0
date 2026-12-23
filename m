Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998846;
	b=ECuF8o1EP2UWzLuvJOm7RKYxbq+GMy9qs6yq2VGxSafWH2H2OFb0BBHQCA3hrXQzKMXg
	 uqp3yGx/glDfEDm2ImbiiQusUm9JPk+gjhfidbIrkZTw0/smOT0aqgjfZfpcrbDbk0U8E
	 SRBGgdT9+oMsKJ5mEMR9D2ENG2Ock1mFE+QuLi/wxj7P55cK6Ovp3+U9IS2JyqkkJBZXL
	 au8z4mlQPZnSxKmD1on0/y6BmdtXBEmEaNUIItQDl14Yo1tfSMuza5obo/QrZS5g169Dn
	 /IZBlbYdJPJmeU1HB2daAEGD+fL/p4k9uVfL0MvaPeWvYQs0hpUhpSIBYzh+Y94sPlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998846;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MoAolyAdTHVxmYaT3uIElR796DnkezA0XZWoRJtHyUo=;
	b=LmywzQ4YuZZSu+Ok7THEHKzJhVJDEx6E7QFLuQs4wjQIFSbHgwllCwzbfqN+crcrTo3r
	 osIB1KWJwsq7CcjrJJhk7AAYlEAUSOLlGKBnZIfZHIikNQ7TmAtwkWaAn//q0HYhCO6pF
	 fQE/SCFOKhz3/3jQimwaTt96PwlTIdG9hk9QmBQPw4dbOyT2T+noRm5RD/i620Xnt9mDd
	 APNG0HSyPxk3muj7OHUPCGcbs3458uFIaepGo4/KwdpV4BR3NUYU/yg/KZpWXuqdRlfeB
	 oc7/bG79eJFKPT09Pig2fd/yDJ/o+jKUDBFxxusqXk+dYkZNLmwif6uoFQP/KzaqY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkrGVrGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD04606A31A
	for <linux-csky@vger.kernel.org>; Wed, 23 Dec 2026 04:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkrGVrGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F9C1F00AC4
	for <linux-csky@vger.kernel.org>; Wed, 23 Dec 2026 04:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998845;
	bh=MoAolyAdTHVxmYaT3uIElR796DnkezA0XZWoRJtHyUo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nkrGVrGLqUtr9ScgyVanQelgnvY8w5uxKz3xBpo5GdRDiZsWjqHm7Fcfzt+K16t1Z
	 oc9ZsR9NnXUTxdBiCBn7J8Lju8iGmpqLP9jn2+Y7vimExBRY80/Jjn4Tijumha9+Z+
	 FaCeTycjtxT3eskEzfRPcgI59/5SEfzJnbWpnqjkoTsPOeNWnMJ2xF3640WiguU5fs
	 zgKk+FSY7ogDHgrEat3QTWMYf4ct9afzl3B55ISazOx1x/jgk9Xb84pqIza0KufZ9k
	 R42Ff3p6ubcKv8vG7qywRWL7BtmOcdxucVBoQG3oijAMOCQkTDWDBNNW0qeFaL6BMq
	 ME+4w1muPafdw==
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so10085035e9.3
        for <linux-csky@vger.kernel.org>; Tue, 22 Dec 2026 20:07:25 -0800 (PST)
X-Gm-Message-State: AB4q+uFcf9PWIdlWc9wVoe1QTz72dn0JPVuPDzkWDrmY8qUtH7NeqW5V
	sj2DDftpga/YwmDUwkxQkNrBvAIUCa1cF+Td33f4j+iyxiVYf/M7nDGCK479Bj35NW4rJYmIwqS
	Ve2KP7iLpVA0lLceA3+jo+6wYIdzegRk=
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id
 5b1f17b1804b1-4bdd6324795mr24230335e9.14.1797998844456; Tue, 22 Dec 2026
 20:07:24 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260921194036.4157985-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <CAJF2gTTRw6tD4dMSvLQwWnEyHNo5pUjxLa7iiDADZtRzTgoERQ@mail.gmail.com>
 <25e38ed23152466a816842cae33195e0@oss.cyber.gouv.fr> <CAJF2gTRhLTRCiHBp8+rYRJzERtfp3exnOE_kyBANMskm207xog@mail.gmail.com>
 <618950db9134221edb47b9747a78fbc6@oss.cyber.gouv.fr>
In-Reply-To: <618950db9134221edb47b9747a78fbc6@oss.cyber.gouv.fr>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 23 Dec 2026 12:07:12 +0800
X-Gmail-Original-Message-ID: <CAJF2gTS0qmMfuuc0y-RHdhEotgtX7stDCkLEuxJJT1MQQ3PGTA@mail.gmail.com>
X-Gm-Features: Aa3M54o_Jt7849NwmLMJ5cTviIGdKlFb0chWzQgynVzc_6cT4VlXhE9M7YNSeO0
Message-ID: <CAJF2gTS0qmMfuuc0y-RHdhEotgtX7stDCkLEuxJJT1MQQ3PGTA@mail.gmail.com>
Subject: Re: [PATCH] csky: ptrace: reload syscall handler after trace entry
To: =?UTF-8?B?SsOpcsOpbXkgSmVhbg==?= <jeremy.jean@oss.cyber.gouv.fr>
Cc: linux-csky@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:54=E2=80=AFAM J=C3=A9r=C3=A9my Jean
<jeremy.jean@oss.cyber.gouv.fr> wrote:
>
> Hello Guo Ren,
>
> Sorry for the delayed answer.
>
> > Please confirm:
> >
> > https://github.com/c-sky/csky-linux/commit/0d7fa420485063231c72f20a9ef0=
4ac8ac4122bf
>
> This commit fixes the reported bypass, yet, could the
> CONFIG_SECCOMP_FILTER guard maybe be dropped? Indeed, when filter
> support is compiled out, the kernel still ignores ptrace syscall
> rewrites right?

Hello J=C3=A9r=C3=A9my,

Thanks for the feedback. Most CK860 systems are embedded and don't
enable SECCOMP_FILTER. This patch is just a targeted fix for the
reported bypass under CONFIG_SECCOMP_FILTER. If we also want to make
ptrace syscall rewrites always take effect (even without seccomp),
that should be a separate change.

--=20
Best Regards
 GUO Ren
