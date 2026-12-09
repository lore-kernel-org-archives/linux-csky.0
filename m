Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809795;
	b=lIjcEdxUaOEFFpGVMB66mXFabNHi5lgdhaz6TmPnBtt5KjDquNLiYS+WV7M0CTy7dpZS
	 1Ego4q33hzQIgA3S7GaowZbIJUQq+EqSVnRErY6CubofNjQYw0Cq8yKWRMC65bejzKDNy
	 PHtHaIzTlYD0b5f3phwkJ0MxUtGLaCDq2SymddJiCJ+7VNRfTkNGX+KKW2/dgsZ3CgKxb
	 AkOnvDOxgTZps2dAN0XQEnV5g9iGSgAzOhQbJteoeDEQ3VlL9XvDpsChKcyZM1pu91JC/
	 J1Bz6NT6IKXHyqlSW35g5oV2ZM3yQyTI+oz8PaKBNL+HBBVgsut3M4j1HabPguumP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809795;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=0dddlsfKHr1xW1qiVpcncNldUVnKxm8uK51fmUsblBKgBmhX+ZZwdu0h8C/AfxXreYUH
	 ZlvCyLqQTDT9PiX1/j5Sdwx8pfPY/vZQPNRESIHQzc3zDG8cMf7+yKWn7Xiyn7kDfZO2t
	 zMA6+ehoAhjJPSnx9NW1WqYgP1Yb2klrdWhXxscVfrsVmMzQA8uTIT0zc3TSUoqjrKLOF
	 DfL/j8lo95x/brTSlN8zlZ366CBQBo/cOAyc5HR5RH7epK5kzFw1HEOKxdvOu4n8TkERa
	 FmLk+Dm968P2x6YXbyEtGOyNsnAN1ZdN9/IvORJ4j2tdCtuByXVoceOD1uq2wa9kvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=j28AO7rF;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D588C606A335
	for <linux-csky@vger.kernel.org>; Wed,  9 Dec 2026 09:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D588C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=j28AO7rF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809794;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=j28AO7rF1MyZPNr15dP7UAPjRMS9OSV7pOJnQjScxzAxsD1UeKIcfteOkpwTJaBR
	BmuIGkZzoM4euRhkcNNcboSyCtx1xjryza6ISRqQw8VmCQcY40hP1qlxivg5p749Iz7
	scWJzm2+yBUCV7v2GUwcLiNtLibiXjCmu0U/Gw4g=
From: Customer Billing <support@mslogicmx.net>
To: linux-csky@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8C?=
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a35a1bc-7ff6c3f7-aa62-457e-a5cd-5d9c0552d4ad-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:49:53 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
