Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2354606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alexrp.com header.i=@alexrp.com header.a=rsa-sha256 header.s=fm1 header.b=Ct6UZOQX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xbNwEIS3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbs6r-00049K-EF; Thu, 10 Dec 2026 23:19:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbs6p-00048t-Uk
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 23:19:51 -0500
Received: from fout-a1-smtp.messagingengine.com ([103.168.172.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbs6o-00006u-5x
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 23:19:51 -0500
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
 by mailfout.phl.internal (Postfix) with ESMTP id 52E4BEC2B1F
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 23:19:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
 by ams-compute-01.internal (MEProxy); Thu, 10 Dec 2026 23:19:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alexrp.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796962785;
 x=1797049185; bh=T44DP+0+VeBHCsQGYaeZB2RpDECRdTYYug64qkxT4rc=; b=
 Ct6UZOQXwn7jqQML1pxdzaqXyAzqkZWJhJZWHlSXXiwcMSXfZ6vVJvzi8L1HVUVN
 oXmtdW+643jopXZnG+MdfFFwlVj+POz3vO0HOBw7708QoUWL7tkyuRymjgI2gm6o
 IsJQADQnAIPOfhj2XneTieNYHZ6IvRpDpL8lVjOr2rTuPObnPH9074mNJXWJ2EWx
 zvi99nEYGx4aYjGRrVezqTocmyCxyT15gywO6b+PGftW+v1/imNizfSiCfqjQTX/
 FFyEH3k1vk5yxhVHe48rp+x+x+bYxIVbS1nzXETHTZ3/rMV6nIxgSTUivqqjsPhr
 hcsAngzzJGWMgFysiGm3uQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796962785; x=
 1797049185; bh=T44DP+0+VeBHCsQGYaeZB2RpDECRdTYYug64qkxT4rc=; b=x
 bNwEIS3d7KW4USGRlybj9q1CZTwiA3YBrGY5EjaFZmYIv5cmWJMtRzLOClV20cex
 xF5Qm5p6hGWNM+V/3Xpuv0Llt6+1lLO2a30aGVugqcZzW4YZUNdYcHLf9iNNUOBA
 HtLTiroC4zQKOQEjYlSN6UYKvUWrOKp6DiTk4jrPX17usk9D8sGO3YQrhbbCd3lg
 vYt/qSeFO/LMdx3E+KkPB/mZJuRk/ukuEaPRoLQ7EuabTYpSNuBcPmGtRqPpKi3S
 Bzv5188QArwzkL43B9QIas7oIK0zmQbslj5nbyCOFJZCXeITTgosn03HR7VWSopb
 EC2YmC5UBsvBZlY5dAQ6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alexrp.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796962785; d=alexrp.com;
 mf=PGFsZXhAYWxleHJwLmNvbT4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:r0KkBdk5pqfZlRjJRFxVw6eOnRvLVhqLRZf0OAe2bWzc5Ds
 33VbIVs+2aw4VRCwC03mMK2gqq/yKNC7oAI4Lvuwm3cPODYW76zNZLny06cvJCLQ
 OWr7u4j8CKM3RhJgZuUUV4AuwHC9at+cO5V8qXVvQ5+dQoyyzmePZpRsBLQqPPcU
 95B4Nk7GB+5KYqgyZRehho2NUFaxeqKWUwI8NaJOMpAcVnSL916brkMl6N8hKgu9
 hZw0mZ3mTcLLH4kZjeHy9aWwE5iY+jX5RicGSXVUQPnUaQtn+c0TF7m4d4AJ2eiS
 ikibVOvrt2LHrdvrjpXNw9b9uPghFLddu8x20Ww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:/DfD/67bURyK32K9q19Nt6sg3oZHUU8wGEfuWrSb6A4=:BXQIsi0D3X7jyKNQVn6xNkyRxC1F/j3S0lffvT4JBbI=;
X-ME-Sender: <xms:3Hkba9KtXDnu46-vESgR8QvnhdE9dqBGnBhsa-EtwRRHRpHFJBdniw>
 <xme:3Hkbaz-Cx-X8Ba9SxRajRLvhEFZf_khtk606f8cIiBEQ4j6ZnbMtzcg696LIWfNMd
 MNXDnAKv9xxvLjsUP-GKj5Es6_DOEfc7QIk6BFJ7D0ftbR0vnsYaJMy>
X-ME-Proxy-Cause: dmFkZTExLzZCQTYJYntFS7otG1ocXRJ92hd2QyX433gE5cFH6wv6Duncj6wsvVAlmGbVnQ
 yp6S9IgCxgM8dZfP6llThsju1tn4ddvQgCBN5FtTfYoFQBy2XiHsJg46QjQsc9OyN2WBu2
 aX5tYNd6/wqW7KWp0FEVuzb6oc9Fzb5T7681JYvcMkSce4jMtoemE+L1SfQWm3/T60GoyE
 wLE2e87z4Ghbvqz6uC+PS58BY2vM/ILEDpAz3CZCzCJxSvd3/afyjqUFAlRwRU6ZMrEbTd
 CULnLNaAjJdx3VelXZUDFlKdJECbXRpGdDW/Bu5gXPGb2pL9DrSJj7frcKXf/3xsgCw+fh
 4cVWybv3b7wnH0pvd5VTTj/H245LXScHH2qngpUV4IIqG5Djjtp3jjc1ReURIbtqUmJa9G
 AcjcD3qEYyRRlq1tBifF5aPRIdif3oSxsd0Vpd3YdrP43CEJ79ywd90ZfG9prkwOfzovvP
 8SfTuqLVpjWdDW2C86xJQBP9FayxGIi+iiXTcgwjShtV9aJBxDUIQ7m9nNer7WuQiVbErJ
 0zXzNP67tWPyL0Vf1OfFL4UKHhBYlNdb+57bqnZGDWugnnBbph3TOFj3C0xJS1fZFw9omK
 UuW8YHNzzGrerSlV0rHxLqUlFzrNjgU/7ZmKEvttJntXPXa5QPMk2eT6CFtQ
X-ME-Proxy: <xmx:3nkba3M0FoaBLhtYlDM0V7bzAKb2hOu2L3ZT9FT57ZSbRBPlZC7jQQ>
 <xmx:3nkbazfROKT-4mUqABGuw13fndaj4-iAbf8NJYHoEmtTtKSpORHf2Q>
 <xmx:3nkba2U78r3LOmoK9zhAWxAJyddf48TSBFbqtPkyooJP-8n6gAaRpA>
 <xmx:3nkba7hhmNwIKutYNDnNKAomqYuawUhpr0BiQUamJp0HBwgSW4dWQQ>
 <xmx:4Xkba1L_X15XhmG-Qgsv_K6Ex4wtzlI6FS40ihv0kIdwxNL4L821_stp>
Feedback-ID: i799648cc:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
 id 5E5D932A009C; Thu, 10 Dec 2026 23:19:40 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ArD4FEEzG8Xw
Date: Fri, 11 Dec 2026 05:19:20 +0100
From: =?UTF-8?Q?Alex_R=C3=B8nne_Petersen?= <alex@alexrp.com>
To: "Richard Henderson" <richard.henderson@linaro.org>, qemu-devel@nongnu.org
Cc: "Laurent Vivier" <laurent@vivier.eu>, "Helge Deller" <deller@gmx.de>,
 "Pierrick Bouvier" <pierrick.bouvier@oss.qualcomm.com>
Message-Id: <d61c8370-7d22-4ae3-bd62-1073a2b21163@app.fastmail.com>
In-Reply-To: <27499b9c-543b-4dce-9916-2c9e1ea8ec07@linaro.org>
References: <20261208162237.307061-1-alex@alexrp.com>
 <20261208162237.307061-3-alex@alexrp.com>
 <27499b9c-543b-4dce-9916-2c9e1ea8ec07@linaro.org>
Subject: Re: [PATCH v1 2/2] linux-user/mmap: fix MAP_SHARED_VALIDATE for guest
 page size != host page size
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=103.168.172.144; envelope-from=alex@alexrp.com;
 helo=fout-a1-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 04:58, Richard Henderson wrote:
> On 12/9/26 03:22, Alex R=C3=B8nne Petersen wrote:
>> MAP_SHARED_VALIDATE | MAP_ANONYMOUS is a nonsensical combination and =
would
>> result in the guest seeing EINVAL for a valid MAP_SHARED_VALIDATE map=
ping
>> when the guest page size differs from the host page size.
>>=20
>> Signed-off-by: Alex R=C3=B8nne Petersen <alex@alexrp.com>
>> ---
>>   linux-user/mmap.c | 34 ++++++++++++++++++++++++++++++----
>>   1 file changed, 30 insertions(+), 4 deletions(-)
>>=20
>> diff --git a/linux-user/mmap.c b/linux-user/mmap.c
>> index 4e3e360ede..a8b5d420e2 100644
>> --- a/linux-user/mmap.c
>> +++ b/linux-user/mmap.c
>> @@ -293,6 +293,32 @@ static int do_munmap(void *addr, size_t len)
>>       return munmap(addr, len);
>>   }
>>  =20
>> +/*
>> + * Modify @flags to be correct for an anonymous host mapping that
>> + * stands in for part of a guest file mapping when host and guest
>> + * page sizes differ.
>> + */
>> +static int file_anon_flags(int flags)
>> +{
>> +    /* Nothing to do for guest anonymous mappings */
>> +    if (flags & MAP_ANONYMOUS) {
>> +        return flags;
>> +    }
>> +
>> +    /*
>> +     * For a file mapping with MAP_SHARED_VALIDATE, we need to
>> +     * change the type to MAP_SHARED; otherwise, the guest will
>> +     * get an unexpected EINVAL for a valid mapping because the
>> +     * kernel (quite sensibly) rejects MAP_SHARED_VALIDATE
>> +     * combined with MAP_ANONYMOUS.
>> +     */
>> +    if ((flags & MAP_TYPE) =3D=3D MAP_SHARED_VALIDATE) {
>> +        flags =3D (flags & ~MAP_TYPE) | MAP_SHARED;
>> +    }
>> +
>> +    return flags | MAP_ANONYMOUS;
>> +}
>
> It also doesn't make sense to use MAP_SHARED with MAP_ANON.
> We're using anonymous memory, not sharing with a file descriptor.

I hadn't thought of that, but it does seem obvious in hindsight.

The function should probably just be simplified to:

    static int file_anon_flags(int flags)
    {
        /* Nothing to do for guest anonymous mappings */
        if (flags & MAP_ANONYMOUS) {
            return flags;
        }

        return (flags & ~MAP_TYPE) | MAP_PRIVATE | MAP_ANONYMOUS;
    }

Does that make sense? If so, I'll send a v2.

