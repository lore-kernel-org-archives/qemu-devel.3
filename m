Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143C7606A33F
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YyMJFP/4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkB-0002rB-Ui; Mon, 21 Dec 2026 06:39:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjx-0002o3-Uj
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjw-0005ir-Fm
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853179;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wkSH6WJFf0ei6HMNSBW0+/7chRaOrPlKdqwmF6flUbw=;
 b=YyMJFP/4ZIyvAeMSUOzJ70kNbyd/A6shB0qMWdscTo53VUzbW9f7gZgGdvdJji6t0WjSru
 MFlm/WGZGOy5nqWmUERzsOFAJNrZUPTtx5QEyzlWws4X3IWJActi2bXrrobtMx2HU8FwDM
 EQNFL5PA2Ijz3LscxohXuFJYAAIQwvI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-275-WIey-hd_Oaixd4k6Gp3Vyw-1; Mon,
 21 Dec 2026 11:39:37 +0000
X-MC-Unique: WIey-hd_Oaixd4k6Gp3Vyw-1
X-Mimecast-MFC-AGG-ID: WIey-hd_Oaixd4k6Gp3Vyw_1797853177
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E6E801800471
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:36 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 21687180197E; Mon, 21 Dec 2026 11:39:35 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 07/27] rust: declare hpet and pl011 devices as secure
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-8-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-8-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315039.2414377.13824050488465268965.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=556;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=bOWZQJtElkVAruKTVB7npWh1LmJ8d4OMNDunkYFJa0Q=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/hex+wqFhVnEsu1v2mz6Jy2lFpNlEsc57Lv
 BtxlzOfwwqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4QAKCRDa6OEJdZac
 5SBCEACXnzEseqbufuJZ1VZMM2CtlwXdfUniOJot08jm9VBZnw5S2zu660DiZr5xVA1WufrcFUf
 +WMsq3VnK0Wtgk1nY5AyvzEIdUdgaNTNofT7JUhXrvyVOJf/kYEvITJd5U2eSu/1JsohSmVOxfi
 HxirkYT/6RxUaOADpkwY/dAfAhTdV3O9bXAVJS4v10G2fO6iMFnNCV9hyWxG313GFfsioRwl+Qn
 XrIpEe1FmV1OxayrG3kszPJTFd/FnvtfoT6TLoNgeF3D8mFM+xIkhwydlXecc+X8xzvIlwH81yS
 RyOUW1CA2CUU2weooMIY3dRmZL9v+nCOWztM+S4/yCw/s8ybz/tYOYkRuvOb40h3S3l+b4sAmqt
 qM+PHUxKg/+uqC0IMwNLgIp/UanlN1y73ZAUiVnGYRSS0Ev9e394nPV2PBQQBh0+g7hc0FXWaCw
 e8lw4ezCo0LGgDMZwfSt2G4Tgz0LN6XE6Mw/neIOBOkLxcYTryeORpbtdSz8xVWqz0rEENVoqpi
 j7nlM2r2CFqeK0ulkFHd3iZMOiwk8cAH0oUNNYm6wLhW3rSCCJgH49bk2ffxbVbZW2ntkswmeWL
 QGp7ukyOkBqAoEbgfBa2sIw6mwbT9RTCtz0nDcU8jv9tqD91a+dHWdJDFc07dpCgNjqcMj7nYu0
 Dgnssxy8dU9SBCA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:16:44 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> If enabling rust, the C impls of hpet and pl011 are replaced
> by the rust impls. For secure machines, qom-test passes
> "-compat insecure-input=crash".
> 
> Since the arm secure 'virt' machine uses pl011 and the pc/q35
> machines use hpet, qom-test will crash if rust is enabled and
> the hpet/pl011 are not declared secure.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


