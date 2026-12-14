Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6BD606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GigBzXt7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FrI4IP0q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nJqhIMt7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SljF4A+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jIkR5nidQZI/z0xAWT8lOQ/mvHvYUBT8nR6MCQo2CVE=; b=GigBzXt74oK65EV8s8kjKCGVtQ
	eXsMGKpLOvcwSc6DL1csAQBXkaFt08Vyn4RCZUzK6gQKKNFy64oPWyIJw9HNE07aKs2JxgbWJlRH2
	pvl2NV9lAF9vnkcLYnjYtpay8zRc0so9G2jiiGaA1/9fmm5Fp+i2WvhANmNqq14Areak=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdC7c-000000001lk-1gth;
	Mon, 14 Dec 2026 19:54:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdC7U-000000001kx-36CP
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 19:54:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ziqtqwGxmlfm62BPQtUhTXE3+KcPuW6C/6zkEEjUycg=; b=FrI4IP0qtvyXagtcAvaU5PBtmq
 f01RIgqBJCWoiP5CxKOjLVHzEDh+hDwMQUuBgEsDkemk5kYGW4SkZmAzxnjN6kdaDe8ea/NtAcTzx
 UV9Acij5YxnG9/pANVeeUBWDfNUSuuIFwoNG3HOZdzUPAc6UxXmCNYCgkiO+3OY15j8k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ziqtqwGxmlfm62BPQtUhTXE3+KcPuW6C/6zkEEjUycg=; b=nJqhIMt7NsBK7GYSn8BcetInpK
 +EoaOR4yh3M1uu8BHdGDk+rYG2sFU9lA+r7mCSk+BXeuC0XRbQRrK5TKcssElYiiUBh4fiAq/s0xN
 qauM4sJE5uWfBy8YGIsrLLaZ2pfqSv/dk7uPTTL4rXf6/MmYNg4rwEMYEuvAvV/8kaoA=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdC7R-000000000Fd-3Bms for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 19:54:00 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso2915321f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 11:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797278031; x=1797882831; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ziqtqwGxmlfm62BPQtUhTXE3+KcPuW6C/6zkEEjUycg=;
 b=SljF4A+9GMej3tubJ/TZxWl39jTyhC/wWX/x17Ce83YTJoSbY80cz3+SkdVnTcvrue
 Z7Ev3jVtf1JRCMTrJYfScGqBwxwAxxdH8pxcVUNPQfbrqEEY5z/U+BZFLJZstbb8zhPN
 rL/lZSWBbKxmbOchL33BRPkOa7m+O3b1srYFgYOsg7DFSbEf08S1l8cFVCruSrj6ENIS
 6EhxfhS9bVx1rKIHc9k2gCKGRbdi9WGftY56zbKkVEWwrZGfa/dWp9Vhg4z7H5bbE8QD
 DQctBRlkjZ5ZOKSK3fCpvvtGLHG8MaokbA8ltVliKMlJbUhFSjh/16Hj8/y1mDKmT+14
 w/Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797278031; x=1797882831;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ziqtqwGxmlfm62BPQtUhTXE3+KcPuW6C/6zkEEjUycg=;
 b=G8/Ux5Rvz9m3idO1GnQKtXcNIbyBlH5dMMwGYhrgSsyhK6VAPUN8kGUyyvaqvK1aca
 UpsKBdIgIc76k+cApCcIutlDJfNGAypA9KkB69ZyJpgp32Y84/AWQfmXpTOuOpw+Tgi6
 Rp7IfIbVlOsSSBQP9CDEjl/DK72kVOyf5QMCxoVs53Z58V7zP8PQENLX2qSp8I8xaPKT
 t8XeGZjNpWlV96sZK/XoEc6ANIN9dnfLL8IRfJJI0pcLPidJL9qObgpxvtE+zc8jbtua
 6h/6TNUnsw0eCGQR7Z6QssUmHoTgs2zlaCczIy3PmUShQRo8P/ebkgQS3V4LaoHySdM2
 VNkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGVSuRGKQi5+CbL6KpWQW1BVhhGbWaRhjX+ovM7MN5hc8rc8alFMDftgl+SwphXac6zkh4SGKWg5pmG3r5+@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFJmcw0ZUcuW8h98uQi3OpARHtzW/HVhnsvT7qrWwZ86hlMDxup
 W0yNC0URRjqqwiJCz4hTY0CAhYMWID4wS9iMyCyrOYS5/4fadQSxzJwoWw7YnuqOm7OAcY8XAPU
 eJI+32waP8dPIjRz00Ed+bRoe5sQSVy+bJjiN/u63I688qp32/6xDSnVsxF9P7zqlp7cy
X-Gm-Gg: AZFdTZdIHFJZZ20esP0AK/VbOOEPVYGaFZeY1pFAzb40NA9NfOYx4xWZBI/pq/3d989
 FkZFBMrMw0mJI+4fCgYnWTZABoRHYWYGTZNjhbn260nL5KYH5tPX/Wp/oN9zQLqAK60qDWYQTLU
 2ZYUuEp7gmpANhGpGpUQqEJfR1KKzPZMF2ENjc+lU3/xmnuZObDo0D4RgzPbgjURtl+r07KoIJ8
 KKoLM524Oj3zh0t81Z8gjOfeUOAK4dOkQQqM1gdIA53EY0hPLQBIz0jLe+opsUOxx3eqgribO4g
 J2FJB4Gyh8MvWObBz8VZyw7W7aZDxjPT9iWVH+YngSyfbEKxBLiuRV2Ud+fov+IFFRIs2B0+Vjk
 1MJ8ULTUYerH+zwwmI83pq+FqLnELXqQb+zdgYJJPw3HEP9QvVHmnlIPxOMibSTaEPL1YU1qvzQ
 HIAteTspmDvgaB3fRwVY0WzI7Z9qahHQB1v4AIdopP4Xti/poaQV3XmKuRqoKQBA730kIblfQWA
 ElTLlilSAk3skUDtlD/sQ1n0K7JRo3lWJL5QdFUP2XCz3S9G2M2eJxANwpsbCWxdO7BjAqNH+Sv
 Yf1PmjWvpmH3THsuFd64I5t/MNqePvMSx8LnPCY2nklqmDEm7TOuBVE1tzUlhOR0lQldVgngH9U
 hfNELrf5Bq41VfzjeuPknwwLwLxN7MSf7ccfmXVhQyW3vUJxNzaEU6LB8sWijksSz1OBpZ8GFfd
 uOGYHxKAqsLivatXZPXkWb/00Ol5ptzAqF4Z4zTA==
X-Received: by 2002:a05:6000:2c0c:b0:4a7:1fca:e548 with SMTP id
 ffacd0b85a97d-4e559f31928mr12613709f8f.39.1797278030969; 
 Mon, 14 Dec 2026 11:53:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e903dea912sm58490f8f.25.2026.12.14.11.53.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:53:50 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 19:53:49 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 1df5e2a50dc1386ec2397e099a5e4ae678cad2fb
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 19:53:49 +0000
In-Reply-To: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a4cbb3b8c66540b6799d9129982eebcd0b771b84-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdC7R-000000000Fd-3Bms
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: read
 the whole SearchList in HasValidSearchList()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 heiko@ist.eigentlich.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8929817407133240364=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8929817407133240364==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/U9Vtnc+8Bc="; charset=UTF-8

--/U9Vtnc+8Bc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Heik=
o Hund=2E

R=C4=83zvan Cojocaru has posted comments on this change by R=C4=
=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=
=3Demail )

Change subject: openvpnserv: read the whole SearchList in HasVa=
lidSearchList()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 3:

(1 comment)

Patchset:

PS3: 
> I don't understand what=
 this tries to solve=2E IMHO nothing is broken as it is=2E
From the `RegGet=
ValueA()` docs:

If the buffer specified by `pvData` parameter is not large=
 enough to hold the data, the function returns `ERROR_MORE_DATA`, and the c=
ontents of the `pvData` buffer are zeroes if `dwFlags` specifies `RRF_ZEROO=
NFAILURE` and undefined otherwise=2E

```
#include <windows=2Eh>
#include <=
ctype=2Eh>
#include <stdio=2Eh>
#include <string=2Eh>

/* HasValidSearchLis=
t() from the current (unpatched) interactive=2Ec */
static BOOL
HasValidSea=
rchList(HKEY key, char fill)
{
    char data[64];
    memset(data, fill, si=
zeof(data));

    DWORD size =3D sizeof(data);
    LSTATUS err =3D RegGetVa=
lueA(key, NULL, "SearchList", RRF_RT_REG_SZ, NULL, (PBYTE)data, &size);
   =
 printf("err %ld, data \"%=2E20s\"\n", err, data);
    if (!err || err =3D=
=3D ERROR_MORE_DATA)
    {
        data[sizeof(data) - 1] =3D '\0';
       =
 for (size_t i =3D 0; i < strlen(data); ++i)
        {
            if (isal=
num(data[i]) || data[i] =3D=3D '-' || data[i] =3D=3D '=2E')
            {
 =
               return TRUE;
            }
        }
    }
    return FALSE;=

}

int
main(void)
{
    const char list[] =3D "corp=2Eexample=2Ecom,eng=2E=
corp=2Eexample=2Ecom,lab=2Ecorp=2Eexample=2Ecom,dev=2Ecorp=2Eexample=2Ecom"=
;
    HKEY key;

    RegCreateKeyExA(HKEY_CURRENT_USER, "Software\\SearchLi=
stTest", 0, NULL, 0,
                    KEY_ALL_ACCESS, NULL, &key, NULL);=

    RegSetValueExA(key, "SearchList", 0, REG_SZ, (const BYTE *)list, sizeo=
f(list));
    printf("SearchList is %zu bytes\n", sizeof(list));

    print=
f("valid: %d\n", HasValidSearchList(key, '\0'));
    printf("valid: %d\n", =
HasValidSearchList(key, 'x'));

    RegCloseKey(key);
    RegDeleteKeyA(HKE=
Y_CURRENT_USER, "Software\\SearchListTest");
    return 0;
}
```

On my sys=
tem (x86_64-w64-mingw32-gcc + Wine) I get:


```
SearchList is 80 bytes
err=
 234, data ""
valid: 0
err 234, data "xxxxxxxxxxxxxxxxxxxx"
valid: 1
```

(=
depending on what's on the stack)=2E



-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
Gerrit-Chan=
ge-Number: 2373
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Revi=
ewer: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attentio=
n: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 14=
 Dec 2026 19:53:49 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comm=
ent-In-Reply-To: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>

--/U9Vtnc+8Bc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Heiko Hund=2E </p>
<=
p>R=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Co=
jocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?=
usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul =
style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 =
0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2373?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</=
a> </p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0;=
 padding: 0 10px;">I don&#39;t understand what this tries to solve=2E IMHO =
nothing is broken as it is=2E</blockquote></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">From the `RegGetValueA()` do=
cs:</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">If the buffer specified by `pvData` parameter is not large enough t=
o hold the data, the function returns `ERROR_MORE_DATA`, and the contents o=
f the `pvData` buffer are zeroes if `dwFlags` specifies `RRF_ZEROONFAILURE`=
 and undefined otherwise=2E</p><p class=3D"blocks" style=3D"white-space: pr=
e-wrap; word-wrap: break-word;">```<br>#include &lt;windows=2Eh&gt;<br>#inc=
lude &lt;ctype=2Eh&gt;<br>#include &lt;stdio=2Eh&gt;<br>#include &lt;string=
=2Eh&gt;</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">/* HasValidSearchList() from the current (unpatch=
ed) interactive=2Ec */<br>static BOOL<br>HasValidSearchList(HKEY key, char =
fill)<br>{<br>    char data[64];<br>    memset(data, fill, sizeof(data));</=
pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">    DWORD size =3D sizeof(data);<br>    LSTATUS err =3D R=
egGetValueA(key, NULL, &quot;SearchList&quot;, RRF_RT_REG_SZ, NULL, (PBYTE)=
data, &amp;size);<br>    printf(&quot;err %ld, data \&quot;%=2E20s\&quot;\n=
&quot;, err, data);<br>    if (!err || err =3D=3D ERROR_MORE_DATA)<br>    {=
<br>        data[sizeof(data) - 1] =3D &#39;\0&#39;;<br>        for (size_t=
 i =3D 0; i &lt; strlen(data); ++i)<br>        {<br>            if (isalnum=
(data[i]) || data[i] =3D=3D &#39;-&#39; || data[i] =3D=3D &#39;=2E&#39;)<br=
>            {<br>                return TRUE;<br>            }<br>        =
}<br>    }<br>    return FALSE;<br>}</pre><pre class=3D"blocks" style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;">int<br>main(void)<b=
r>{<br>    const char list[] =3D &quot;corp=2Eexample=2Ecom,eng=2Ecorp=2Eex=
ample=2Ecom,lab=2Ecorp=2Eexample=2Ecom,dev=2Ecorp=2Eexample=2Ecom&quot;;<br=
>    HKEY key;</pre><pre class=3D"blocks" style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;">    RegCreateKeyExA(HKEY_CURRENT_USER, &q=
uot;Software\\SearchListTest&quot;, 0, NULL, 0,<br>                    KEY_=
ALL_ACCESS, NULL, &amp;key, NULL);<br>    RegSetValueExA(key, &quot;SearchL=
ist&quot;, 0, REG_SZ, (const BYTE *)list, sizeof(list));<br>    printf(&quo=
t;SearchList is %zu bytes\n&quot;, sizeof(list));</pre><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">    pr=
intf(&quot;valid: %d\n&quot;, HasValidSearchList(key, &#39;\0&#39;));<br>  =
  printf(&quot;valid: %d\n&quot;, HasValidSearchList(key, &#39;x&#39;));</p=
re><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">    RegCloseKey(key);<br>    RegDeleteKeyA(HKEY_CURRENT_US=
ER, &quot;Software\\SearchListTest&quot;);<br>    return 0;<br>}<br>```</pr=
e><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">On my system (x86_64-w64-mingw32-gcc + Wine) I get:</p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;"><br>```<br>Searc=
hList is 80 bytes<br>err 234, data &quot;&quot;<br>valid: 0<br>err 234, dat=
a &quot;xxxxxxxxxxxxxxxxxxxx&quot;<br>valid: 1<br>```</p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">(depending on wha=
t&#39;s on the stack)=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail">change 237=
3</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I7=
3dc52dcc1196b57d672ff2303380f5ec9215a43 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2373 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Heiko Hun=
d &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Heik=
o Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;fra=
nk@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Mon, 14 Dec 2026 19:53:49 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Heiko Hund =
&lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>

</body></html>
--/U9Vtnc+8Bc=--


--===============8929817407133240364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8929817407133240364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8929817407133240364==--

