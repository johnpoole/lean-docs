"""Tables that exist in the PDF only as pictures, so the text extraction has
nothing for them. Found by running OCR over every page that holds a large
image and comparing with the extracted text. Typed in by hand from the page
images (by Claude) and not verified by script: treat every figure here as a
premise that needs a second reader.
"""
Y = ['2026', '2027', '2028', '2029', '2030']
def op(page, dept, unit, exp_on, exp_one, exp_tot, rec_on, rec_one, rec_tot, rev_on, rev_one, rev_tot, contrib, withdraw, net):
    rows = [('Expenditures', 'Ongoing', exp_on), ('Expenditures', 'One-time', exp_one), ('Expenditures', 'Total', exp_tot),
            ('Less: Recoveries', 'Ongoing', rec_on), ('Less: Recoveries', 'One-time', rec_one), ('Less: Recoveries', 'Total', rec_tot),
            ('Less: Revenue', 'Ongoing', rev_on), ('Less: Revenue', 'One-time', rev_one), ('Less: Revenue', 'Total', rev_tot),
            ('Reserve Activity', 'Contribution', contrib), ('Reserve Activity', 'Less: Withdrawal', withdraw), ('For Approval', 'Net budget', net)]
    return [dict(page=page, table=90, heading='Operating budget ($ millions)', cols=Y, group=g, label=l, cells=c.split(), dept=dept, unit=unit, image=True,
                 raw=f'{g} {l} {c}', note='', cont=None) for g, l, c in rows]
D5 = '- - - - -'
IMAGE_ROWS = (
    op(102, 'Calgary Police Service', 'Calgary Police Service', '684 738 764 786 807', '1 2 4 2 1', '685 740 768 788 807', '4 4 4 4 4', D5, '4 4 4 4 4',
       '70 70 70 70 70', '1 - - - -', '71 70 70 70 70', '6 6 6 6 6', D5, '615 672 700 720 739')
    + op(107, 'Civic Partners', 'Civic Partners', '150 163 190 201 208', '7 - - - -', '157 163 190 201 208', D5, D5, D5,
         '- 2 2 2 2', D5, '- 2 2 2 2', '0 0 0 0 0', '- 7 7 7 7', '157 155 181 192 200')
)
# Financial summary of 2027-2030, page 11 (a picture). Columns: ongoing, one-time, capital for each year.
SUMMARY11 = dict(
    years=['2027', '2028', '2029', '2030'],
    requests=[(527, 79, 4421), (386, 214, 5585), (347, 52, 5017), (328, 41, 4950)],
    available=[(143, 145, 4421), (88, 50, 4693), (90, 50, 3892), (110, 50, 4096)],
    required=[(384, -66, 0), (298, 164, 892), (257, 2, 1125), (218, -9, 854)],
    tax_ongoing=[15.0, 8.9, 5.5, 4.1], tax_capital=[0.0, 1.1, 2.2, 1.9], tax_total=[15.0, 10.0, 7.7, 6.0])
