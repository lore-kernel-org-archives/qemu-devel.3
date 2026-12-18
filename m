Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D335E606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MDN0bQO9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVrb-0005RM-7P; Fri, 18 Dec 2026 06:11:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrG-00052M-Ez
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrF-0002tT-0h
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592240;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Tq896ocU165Lal3WMToH5onxY8WxkYn50XeOXomSKW4=;
 b=MDN0bQO9F/ze7LGICx0z0tn/hOgoS4bm2hkZFP2N9u3isSQpdktLdxkwcWrBYupm5d9Xle
 lbRSbzjToDIXB/rO5EoZBfWCMInd3IRhkgx5UZDEq9Yl0JSSJgZPi1Hmi+pvEZvgx712Ld
 D2+TkSR8t3/VVC9nb6a5jcFXVUv+aOE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-107-x7vp1S5qPqahJDFNStfKgw-1; Fri,
 18 Dec 2026 11:10:35 +0000
X-MC-Unique: x7vp1S5qPqahJDFNStfKgw-1
X-Mimecast-MFC-AGG-ID: x7vp1S5qPqahJDFNStfKgw_1797592234
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 616C319541AF; Fri, 18 Dec 2026 11:10:34 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 566A1180034D; Fri, 18 Dec 2026 11:10:32 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 12/16] net/slirp: add query-netdev-user-hostfwd QMP
 command
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-12-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-12-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220032.1359500.677646453611860871.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=701;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=yUqpvisddyBHDUSfqeAZ/mXMAmf4fL9srbglEHjAsA4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSLI2al+Jq/CfCshaGBZ7uvf+u1hX11dYIpl
 hiKc9cPFiOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUiwAKCRDa6OEJdZac
 5QMfD/kBbHs+J5GLku2DqhXWMc+qG48L1Ouwmh7p4ZGwtOXHFMvKWg0FbKlH3Rh7HWwVaKdkoyM
 xxUyOjBAwU8wiObn0qQYXqGvH+meMSA82VFtKL9r7B9dR7X1Bo/t3iDU79vUsMksqd/oLai53H+
 kiWl/wGK0SdtoAIO9IWWmjsSTgMrks38BAEO+33XS3wiSjA7DtNO00IHC67B9livYQZzsX7v5fq
 xcn3v6KgV5khktfrD5EWjkNOFa/RLOqJq4IHVuYZlXQH6k1IjUtVyRk0qQTyjAMc+JUjmKBRUkk
 3W23Nj47ZHGcaAW7YeC2XgGzyNw90DK6LH17Ik/02Usjw598USzvXtMElDr/r73DX16ctMDA7Tb
 OE4ERCuxIZIwpuK4XSh53ePC3TtS5Fmx3a9RRshCLuCfhmdDjmQxfesf8ZNGPbLSi5UIf+ESmME
 4q7GaxAE/Q+ptJBEyJK5oVeB4luTMdq09febkSxC1T1dIKYgD9XJoQHATIWfD3vSF1fzFo1Nn0L
 372i94wZ8iC6iuCvn55QXqK/m21fYqH65PspnkaeEOSVsCDl8Q1JHWlHAVF5WrAI9Fxj5v34bq6
 ctYZZ1vfiCLACIGrqDZbK+InMnw70jV2shp8tJmrAHA3j/AQRelTIIF2tYtp+geawkccFNpoZ/4
 Pfy91ZdR7jdPDfw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:51:41 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> The only way for a management application to learn which host
> forwarding rules a user mode network backend has is to parse the human
> readable connection table returned by "info usernet" or
> x-query-usernet. The latter is explicitly unstable and meant for
> debugging.
> 
> Add query-netdev-user-hostfwd, which returns the active host forwarding
> rules of all, or of one given, user mode network backend as structured
> NetdevUserHostFwd data.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


