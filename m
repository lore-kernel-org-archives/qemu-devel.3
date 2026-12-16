Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA3D60A5BE2
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaSchfOx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdvDf-0007Tc-1b; Wed, 16 Dec 2026 15:03:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <connorkite@gmail.com>)
 id 1xdvDb-0007R4-UA
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:03:19 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <connorkite@gmail.com>)
 id 1xdvDa-00079F-BV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:03:19 -0500
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-55ade1de0b4so453361cf.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 12:03:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451395; cv=none;
 d=google.com; s=arc-20260327;
 b=X/Iiqi+zqj5u+20FFAthqa7uvwgGLvC3Ts/D4M6oY5BugOCquAy17FuhVnMBaGorly
 oX9wBXlOrgzDJCztTHlpbiqFLpvs3KoaN9LCB7sLLSUoivLzVXg16vC78g5O8D1+YGcx
 NldmDVtO1JBxei1OT/Vq66Bf18BgL3Iw/zIHarkDE2lHU7d021naOzXKIeWljMhklkym
 WYfLsQuEpjdtDxMVxgeUuh6D74CAESARy7d5Ueb9WNHGQlBmw8dD5lv4JhPxRsZMvgd5
 +qO5bAlx9kA8RWvYcZPzlgBRv0O5yE4WcLZLFypsWG5xX9hl3+zC38ZaJytzClE2iogU
 gyCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=W6Db/xWO9VCJndmJG0RDxwET7cNWWCPqUZ28AKV9DLU=;
 fh=kImdtAFDbEuGgLLZAHDE20nMtmkGvzlZp81HFNc5tfA=;
 b=bKsARHG1EN32s87CoCAh7R/UAumbNJ7mgdFmYuZPlgcfpRQuC6JN5m8cohD35PY+K1
 yTwJZBSN6tjb5C7IyS3D49nlLoDUBE2TaLU3mdEyOONIoHYEAAZ4YsSmZt5QFhlTytmr
 AiecRFQt+nL+B0//tuSQu3JGVAsaftetdRFnReo1p0V4BLqtkCdIVkIcIS1HEGzHhpwe
 kk9ozUaoqXrys3WzW0W4ifcPYgaJw/oHj7LTR3k2ASynAbo4ZPAE3NtyI9Hp4iJaQ8uF
 MjNUori9tUxlNLYHloWtnjJy1+UDuhw5ln7yT7iEbII19HCFU0hxWEwvnM8S9GdA4hwB
 G0Qw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797451395; x=1798056195; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=W6Db/xWO9VCJndmJG0RDxwET7cNWWCPqUZ28AKV9DLU=;
 b=JaSchfOxvVOstqUUL6Tyoujr2F8InZMNbWGcuEpgbmCSCezlILChmVNa+ZhVDizgl9
 GKJIlrlA1H8HYL+B6YbjEcIsAZkrWOF6kpHrHmE2ToKR0bBSbieWwLI9eujtgrQBtp/x
 vtYalQfrFT+u+EvTRpkYcTWyYJbTsdX8itUlDztfw2RmOEIwVlBjMdty0vlLDLWebo1w
 8vcPaMd7iOsAEMZ0hzK85y2MvEeR2e59+nONPbUXauiDpraSVoZ5WuU0mapGiqazaYn0
 i7KiFkVNYwswC5F+YDl4kUfzGFUvo4EKrYZMiDoEtw77GtiUF9bZb9DxaZBO/l3Sp5yq
 D5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797451395; x=1798056195;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W6Db/xWO9VCJndmJG0RDxwET7cNWWCPqUZ28AKV9DLU=;
 b=J/ROXBBAbttjOMfwt662lpzEs2JU6AWLQF5nuVp9aW13gSbLdsuwyAebINL22Z8Dd9
 V7Po0hUCpkeAiXVuRSCsiAuarwlOWfuSZRJiTTEkbgCRkpKYyfHZDDCQcmqd7qhT5gsJ
 KYMRoAmERnz5eWbBCt91tmDM9MDTRDxgk7cuw5su6kaA+rsvJ3DsC00W8COOcGWxnjGN
 bjWSzi3UfJ0LOvXKVLQNC6fIwWj7U6cGMi7asowXD4zT1pIhHvY/uLHchU3+f5DklS51
 A2yrXRknraTOkmGM+Nt/7S3y+5cLOkhHrI9VdEirBOvf2oNq1WMx2klzhdbJTQ31tE/E
 BOOw==
X-Forwarded-Encrypted: i=1;
 AL+hErGex/Ar/9trTAjSCBh7TsoCYQH2D5MkU+PJI2jlr/A9b4EF7q0UUy26MUGFRRIIsySPA79a6coNFf/k@nongnu.org
X-Gm-Message-State: AB4q+uE47dR3dcCCF+W7/e1T+Sa+yYe5CdAB8uLpLS2KfEdnEX9ytLQ7
 QkAvqmXexb0JvwnSSSHpdbZsWjNDc1woJOu6Y0zSpilxVb+a5NFNJLAnNPp1M7xbqV7TvYRNp/Y
 fk0l9INOmM2anQcE/b56DYWd6c0195AU=
X-Gm-Gg: AZFdTZfckfk+HiTxy0XQGnOzmOxCHDsEbs3RaWMpRMfPJBABTIyBTy32ISIEfy6upmU
 cO5qCvDXgPlJF9wj44O45QU8UJZ0SG2GjGzBwn/X4ZalF5eMZfep10i40XCC95msHoJ16+UFc+8
 BpSRT5CisrrIGp1NItgf0zxFEEj37BCSjkx853z0WLGDS97eJH0RPHfE8WFTrRUsbuoC5g8yuxb
 a/jdHeejASpU6vjnOtuPTeBb3Qzlf6BZPKiOUPPWBxwpPz/8XUacN9sB9AiFwL22Uq2VnAhJrLA
 CdbCjBqE0AKiHQ17OXMKP1cgpIqKw6lCuoMSME4reDEjzsrXBYQIfNYbjoDjYjG4H1KN8bb/whZ
 4dpWSE5glJdUPlqpSQ1zq/3vgUSUAH7DjPYNUW1cGDGXMHMata/Y26aaUXjmWZti2fePrMuu2sb
 WhgsK23yXYmj8CpPJb1tjvSYSXuMfHlcOy18LWbfUhH5wfxUFRwM4J6FpQBU8tcLSnyD/tRw==
X-Received: by 2002:a05:622a:514c:b0:536:3fa7:2c39 with SMTP id
 d75a77b69052e-5603dd93c34mr65684031cf.20.1797451395373; Wed, 16 Dec 2026
 12:03:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123231319.377104-1-connorkite@gmail.com>
 <e271405f-b7fe-48fa-bca2-964945c38994@oss.qualcomm.com>
 <awakcwEP6eYCeb-A@sgarzare-redhat>
 <CAJaqyWcUpP2c-B70OLeWyBpkZjVPsN3Vm5iyAUVeZG=DaR6+Hw@mail.gmail.com>
 <54c83094-e441-49ba-ba89-d4ef7bc40e78@oss.qualcomm.com>
 <awb8b6woM0vqRpow@sgarzare-redhat>
In-Reply-To: <awb8b6woM0vqRpow@sgarzare-redhat>
From: Connor Kite <connorkite@gmail.com>
Date: Wed, 16 Dec 2026 12:03:03 -0800
X-Gm-Features: Aa3M54rnQOOrVxPZLOutiLwERAWMV9t8bH3uLNMIL-arGOSXtOYnpfPbz5v2hQ8
Message-ID: <CA+spn3rei30PB8-1_j6p6HAvrB1mtLKzRON+vS7j47Ve-Lg6xQ@mail.gmail.com>
Subject: Re: [PATCH] hw/virtio/vhost-shadow-virtqueue: clear ndescs after use
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Eugenio Perez Martin <eperezma@redhat.com>, qemu-devel@nongnu.org, 
 Hanna Czenczek <hreitz@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=connorkite@gmail.com; helo=mail-qt1-x832.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 7:24=E2=80=AFAM Stefano Garzarella <sgarzare@redhat=
.com> wrote:
>
> On Wed, Nov 25, 2026 at 10:42:32AM +0100, Philippe Mathieu-Daud=C3=A9 wro=
te:
> > On 25/11/26 10:16, Eugenio Perez Martin wrote:
> > > On Wed, Nov 25, 2026 at 10:05=E2=80=AFAM Stefano Garzarella <sgarzare=
@redhat.com> wrote:
> > > >
> > > > On Tue, Nov 24, 2026 at 08:41:04AM +0100, Philippe Mathieu-Daud=C3=
=A9 wrote:
> > > > > Hi Connor,
> > > > >
> > > > > On 24/11/26 00:13, Connor Kite wrote:
> > > > > > When a shadow virtqueue detaches the buffer associated with a u=
sed element,
> > > > > > it adds the descriptor chain to the head of the free-elements l=
ist. However,
> > > > > > this currently happens after svq->desc_state[last_used].ndescs =
is set to 0
> > > > > > in vhost_svq_get_buf, introducing a bug.  Only the first elemen=
t in the used
> > > > > > descriptor chain is added back into the free-elements list, wit=
h subsequent
> > > > > > elements being potentially orphaned.
> > > > >
> > > > > Not really added to the 'head of the free-elements list', but the=
 former
> > > > > chain tail to free_head, then makes id the new head. Suggested re=
word:
> > > > >
> > > > >    vhost_svq_detach_buf() uses the head descriptor's ndescs to fi=
nd the
> > > > >    last descriptor of the chain and reinsert the whole chain into=
 the
> > > > >    free list. vhost_svq_get_buf() currently clears ndescs before =
calling
> > > > >    it, so multi-descriptor buffers are recycled as single descrip=
tors and
> > > > >    the remaining descriptors are orphaned.
> >
> > What about that suggestion?
>
> Yes, I agree that your suggestion is better.
>
> @Connor, please can you send a v2 updating the commit message, adding
> the fixes tag and CCing stable?
>
> Thanks,
> Stefano
>

It looks like Philippe updated the wording and this update has been
merged.  Thank you all, especially Philippe!  I've been ill the last
couple of weeks and let things slide more than I should have.

Thanks!
Connor

