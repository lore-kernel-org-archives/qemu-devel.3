Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99EE606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jHqlUiOx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYeAV-0006yE-3q; Wed, 02 Dec 2026 01:50:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYeAT-0006xv-59
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 01:50:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYeAR-0007uG-50
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 01:50:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796194215;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fagMAoCB6UU1TIY3hcwkP8o5ElXcr1RsAKW0R5NRxFM=;
 b=jHqlUiOxHCj8W+zmRduGUM2ytTLpaLbl304pyez7tNAwnpmRaozhZUUqnV0ccf8BUFO+4m
 U+a6YqJzsXBXcx+JGSXKxwrDe1FEdhKYTg95/tUnQNn59HkV9DkF9cFU0nzT79+OxTFQ9U
 w+nHF16jGAbfPrBWiAQ1sdGtjbCEmn4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-249-hzZgaF77MGqp8f8Zj0J7BQ-1; Wed,
 2 Dec 2026 06:50:08 +0000
X-MC-Unique: hzZgaF77MGqp8f8Zj0J7BQ-1
X-Mimecast-MFC-AGG-ID: hzZgaF77MGqp8f8Zj0J7BQ_1796194207
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 39815180A9F5
 for <qemu-devel@nongnu.org>; Wed,  2 Dec 2026 06:50:07 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 309FF3000393; Wed,  2 Dec 2026 06:50:05 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH for 11.2] io: fix busy-wait when uncorking
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
In-Reply-To: <20261201181559.3015655-1-berrange@redhat.com>
References: <20261201181559.3015655-1-berrange@redhat.com>
Date: Wed, 02 Dec 2026 10:50:01 +0400
Message-Id: <179619420184.42427.14326774902107625091.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1628;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=vLh0kzKlmyfwN/1/Ii0AhXkWOmrYiyDNdrKV1UQBYws=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrD7+bhACM7MXsk6a1DMCt/HmwA9AK/QwNnqBIj
 YurgDsKbEuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw+/mwAKCRDa6OEJdZac
 5SQRD/9xBpggYGJJT919u6eOYWvrXiOfKdq3ioNTpQ29qTkdYQBUownWaH6wM8EufU62cI2fxka
 5ZOOhJcCW+yYaF8d/WcCH2dTpb/Mb+XbI9OuC95IVG7jmu8Owe7KcMNVdND+VF0YbL/GCjQ8Bp+
 J7L7r2Z1qy+QLajKH5l2FFChryTg5bjleScASx55JRID1ssKT0sH0HB0wnra8aLAzpxqZMBfMJU
 5rJm0AI8V+RYj/bc3fvJ8E2GYfRPhQC20pb44U3tH1MsuQc757w7ys7WyY1uXKnayVEovrmLdIK
 EY1oitUzam8PxraHUm1B5BhpAuDRn/jFyd+mTpz+ubMXVfYQh32XdjLegzm/tRdfJ3Ktz/KrcEP
 yWOaB72yM+oPZ5G9G4dPAYDjsaUQblhRpLO/UPVhaVrNXpZAP8yHUJbDHMS7O6MM3zARXXvIDwJ
 HGTzB4hdpgLuJiinQ2XVHnYKMQeOHyVSyJXYk2+TDo+uF7wunNDPKhxForlX3RG0rDbNvn7cU/W
 CoSi5juL9XynndRQeqgIxUPThTv7QEpEU6O40w/grLLwJOz5kl/I1k6JpuGqtNRzflWC1teTojj
 Z+a+r9Vwfmdz36VD+5fNP61Kr+DVnhIRvTmTKnb8n68mnAgDSP3FOxCy/qg0fGgcsApkXJioJuS
 SDf1/S+RNrlpaLA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> If we have corked data pending on the TLS channel, when uncorking
> if we don't make progress sending any data, the code currently
> busy-waits as it mistakenly expects QCRYPTO_TLS_SESSIONERR_BLOCK.
> 
> This return value is never set by the uncork method, as that will
> always return the amount of outstanding data. IOW, to detect this
> situation we need to look for the amount of corked data being
> unchanged.
> 
> The busy-waiting would allow a lesser privileged, but none the less
> authenticated & authorized, network client to create a denial of
> service attack on the whole VM which can be owned by a user with
> high privileges.
> 
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5027
> Fixes: CVE-2026-141376
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> Message-ID: <20261201181559.3015655-1-berrange@redhat.com>
> ---
>  io/channel-tls.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/io/channel-tls.c b/io/channel-tls.c
> index 5b0524e68dde..1da9cd08ef04 100644
> --- a/io/channel-tls.c
> +++ b/io/channel-tls.c
> @@ -462,7 +462,7 @@ static ssize_t qio_channel_tls_writev(QIOChannel *ioc,
>       */
>      while (tioc->corked) {
>          ssize_t ret = qcrypto_tls_session_write_uncork(tioc->session, errp);
> -        if (ret == QCRYPTO_TLS_SESSION_ERR_BLOCK) {
> +        if (ret == tioc->corked) {

Given ret will be promoted to size_t, we should check ret < 0 before
this comparison. Otherwise:

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


