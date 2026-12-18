Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21CE606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C4MX3p92
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVr9-0004sV-VE; Fri, 18 Dec 2026 06:10:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVr6-0004rT-Pf
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVr5-0000VD-5V
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592230;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QEZ1crJNg5igaTvZfOKe0pcaCO6p0bpHuH+1YFnrniU=;
 b=C4MX3p92dlMO0fC3TxpYjDJH6to1jPeaSsTrRAKMzZdVe7GGqa+2eyvjfzVaI/UJNX9G1f
 SYOM3W5SkjbTySg1BNLAPnMYFGs8/dc0OB8KbN+qfVBAm3Cp7JStV+oXPEPBYOxb9j4E3F
 OB3hlzMT8Z1j20ZLwVH1JM2lqX6o2ic=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-97-GeVgAuwzNN2w1TtjQYnSWQ-1; Fri,
 18 Dec 2026 11:10:28 +0000
X-MC-Unique: GeVgAuwzNN2w1TtjQYnSWQ-1
X-Mimecast-MFC-AGG-ID: GeVgAuwzNN2w1TtjQYnSWQ_1797592227
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0DE9519560BC; Fri, 18 Dec 2026 11:10:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3D92418004F5; Fri, 18 Dec 2026 11:10:25 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 10/16] net/slirp: accept relative Unix domain socket
 paths for host forwarding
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
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-10-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-10-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220029.1359500.440664792806403919.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=699;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ZHlIrAOD7qa24C746jEwsM6gD2C5pPvP90LIGlzGwts=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSL5WVmCpp7vw+Tk0zxhv3D06HHMZSoWNXtp
 rUz7x8kiEeJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUiwAKCRDa6OEJdZac
 5cgrD/0VOM/AvnCbznERqUPwHmQmmN6eDvNYNMoednkAHSqJ+5qbL/j08ww1zJa81lFODwOLTl8
 TTKYhxlKYDA1KpSzIr2srFoZ3d2+ZSd5ng2QRZfOQHUMpTlQCx5M8walEvI4LRI8iztlQDJjo85
 gukbT5sSYYtgwAT3VPT7Rbr+G5NIGSg+GbgqqtEmYO9dowiByDh/rfLbUfaNru80Dcw275hEGD/
 14c6/tMoYNrdzVnCZY+2NJvYNzRXpUBB+Tf2h4M9BhwWGnjOs3gMymab35i+UErjhlYOqqsFYkp
 +wve9WVslSGeOsomxlsD8MPZqx7pSZ4D+EphTYLNLsme6unZDPYMC2b3SeBt/+oTlkWZzJkQc1O
 ThDrGCjJR07xA1f0a8PkM+I8FrTHZqgicedHFFrh+9Vi8c7pgWg0k9IJ25eTkJqVPC/yqiTeGAv
 ouAqEg41RDOMQSLc2kJ6G/3ynskKGzSOc6uWjt4rKveFZ+h9749kiBnG3v6KmHPgt8HxlLPbwvo
 TaeaxxYtUtdUzWItJjrgOaVjX+zE7dc/AjJ9ZQCp+ohhSNSofCSJpbi1OuhV8/Dq9VyVLh4plbO
 wYstZI5O8K5caEvrgolJgct5raDTTokJQILfOFu1gSqyvE9LlSo/AJtP8YWD/78CB6017GLeILD
 fRA3ntLvr7Yg2wA==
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

On Thu, 17 Dec 2026 15:51:39 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> A Unix domain socket host forwarding rule has to use an absolute path
> so far. Relative paths would mostly work, as libslirp binds the socket
> relative to QEMU's working directory, but the path of a recorded rule
> would then depend on the working directory, which changes with
> -daemonize after the command line rules have been set up. Removing a
> rule would not work either, as libslirp compares the path to the one
> the socket was bound to.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


